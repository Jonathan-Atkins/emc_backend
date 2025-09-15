# spec/workers/clickbot_worker_spec.rb
require "rails_helper"

RSpec.describe ClickbotWorker, type: :worker do
  before { Sidekiq::Worker.clear_all }

  describe "sidekiq options" do
    it "uses the critical queue" do
      expect(described_class.get_sidekiq_options["queue"]).to eq("critical")
    end

    it "retries twice" do
      expect(described_class.get_sidekiq_options["retry"]).to eq(2)
    end
  end

  describe ".perform_async" do
    it "enqueues one job" do
      expect { described_class.perform_async }.to change(described_class.jobs, :size).by(1)
    end
  end

  describe "#perform" do
    it "runs the full pipeline in order" do
      worker        = described_class.new
      csv_path      = "/tmp/job_ids.csv"
      processed     = [ { job_id: "J1", company: "Acme", position: "Dev", location: "Remote", date_applied: nil, status: "pending", url: nil, salary: nil, metadata: {} } ]
      local_result  = { success: 1, updated: 0, errors: [] }
      neon_result   = { success: 1 }

      expect(worker).to receive(:run_clickbot_script).ordered.and_return(csv_path)
      expect(worker).to receive(:process_csv).with(csv_path).ordered.and_return(processed)
      expect(worker).to receive(:seed_local_database).with(processed).ordered.and_return(local_result)
      expect(worker).to receive(:push_to_neon_database).with(processed).ordered.and_return(neon_result)
      expect(worker).to receive(:archive_and_cleanup).with(csv_path).ordered
      expect(worker).to receive(:send_success_notification).with(1, local_result, neon_result).ordered

      worker.perform
    end

    it "logs and re-raises on error so Sidekiq can retry" do
      worker = described_class.new
      error = StandardError.new("boom")

      expect(worker).to receive(:run_clickbot_script).and_raise(error)
      expect(worker).to receive(:handle_error).with(error).and_call_original

      expect { worker.perform }.to raise_error(StandardError, "boom")
    end
  end

  describe "#process_csv" do
    let(:worker) { described_class.new }

    it "skips blacklisted companies and stores valid rows" do
      # Stub Blacklist with an .exists?(name:) signature
      stubbed_blacklist = Class.new do
        def self.exists?(name:) = false
      end
      stub_const("Blacklist", stubbed_blacklist)

      # Stub ImportedJob to return an object with id
      stubbed_imported_job_class = Class.new do
        def self.create!(**)
          OpenStruct.new(id: 42)
        end
      end
      stub_const("ImportedJob", stubbed_imported_job_class)

      Dir.mktmpdir do |dir|
        csv_path = File.join(dir, "job_ids.csv")
        CSV.open(csv_path, "w") do |csv|
          csv << %w[job_id company position location date_applied status url salary]
          csv << [ "1", "Blocked Co", "Eng",  "SF",     "2024-01-01", "APPLIED", "http://x", "$120k" ]
          csv << [ "2", "Good Co",    "Dev",  "Remote", "bad-date",   "",        "http://y", "85,000" ]
        end

        allow(Blacklist).to receive(:exists?).with(name: "Blocked Co").and_return(true)
        allow(Blacklist).to receive(:exists?).with(name: "Good Co").and_return(false)

        processed = worker.send(:process_csv, csv_path)

        expect(processed.size).to eq(1)
        rec = processed.first
        expect(rec[:job_id]).to eq("2")
        expect(rec[:company]).to eq("Good Co")
        expect(rec[:position]).to eq("Dev")
        expect(rec[:location]).to eq("Remote")
        # Worker currently returns empty string if CSV status is empty
        expect(rec[:status]).to eq("")
        expect(rec[:url]).to eq("http://y")
        expect(rec[:salary]).to eq(85_000.0)
        expect(rec[:date_applied]).to be_nil
        expect(rec[:metadata]).to include(:source, :imported_at, :raw_data)
      end
    end
  end

  describe "#archive_and_cleanup" do
    let(:worker) { described_class.new }

    it "copies file to archive, deletes original, and prunes old archives" do
      Dir.mktmpdir do |archive_root|
        stub_const("#{described_class}::ARCHIVE_DIR", archive_root)

        Dir.mktmpdir do |d|
          csv_path = File.join(d, "job_ids.csv")
          File.write(csv_path, "job_id,company\n1,Good Co\n")

          old_archive = File.join(archive_root, "job_ids_20000101_000000.csv")
          File.write(old_archive, "old")
          t = 40.days.ago.to_time
          File.utime(t, t, old_archive)

          worker.send(:archive_and_cleanup, csv_path)

          expect(File.exist?(csv_path)).to be(false)

          new_archives = Dir[File.join(archive_root, "job_ids_*.csv")]
          expect(new_archives.size).to eq(1)

          expect(File.exist?(old_archive)).to be(false)
        end
      end
    end
  end

  describe "helpers" do
    let(:worker) { described_class.new }

    it "parse_salary parses common formats" do
      expect(worker.send(:parse_salary, "$120k")).to eq(120_000.0)
      expect(worker.send(:parse_salary, "85,000")).to eq(85_000.0)
      expect(worker.send(:parse_salary, nil)).to be_nil
      # Current worker returns 0.0 for non numeric due to to_f
      expect(worker.send(:parse_salary, "not-a-number")).to eq(0.0)
    end
  end
end
