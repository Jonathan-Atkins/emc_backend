# app/workers/clickbot_worker.rb
class ClickbotWorker
  include Sidekiq::Worker                               # makes this class a Sidekiq worker

  sidekiq_options queue: "critical", retry: 2           # jobs go to "critical" queue, retry twice if they fail

  # Paths and constants used by the worker
  CLICKBOT_PROJECT_DIR = File.expand_path("~/darkwing_duck/emc/click-bot")  # adjust to your path
  SCRIPT_NAME = "open_linked.scd"                            # script to run with osascript
  DESKTOP_PATH = File.expand_path("~/Desktop")                 # location where CSV appears
  OUTPUT_FILENAME = "job_ids.csv"                            # name of the CSV file
  ARCHIVE_DIR = Rails.root.join("tmp", "clickbot_archives")   # archive old CSVs here

  def perform
    Rails.logger.info "[ClickbotWorker] Starting daily clickbot job at #{Time.current}"

    # Make sure archive folder exists
    FileUtils.mkdir_p(ARCHIVE_DIR)

    begin
      # Step 1: Run the external AppleScript to generate the CSV
      csv_path = run_clickbot_script
      # Step 2: Parse and clean the CSV rows
      processed_data = process_csv(csv_path)
      # Step 3: Save the data to the local Postgres DB
      local_results = seed_local_database(processed_data)
      # Step 4: Push the same data to Neon (remote Postgres)
      neon_results = push_to_neon_database(processed_data)
      # Step 5: Copy the CSV to archive, remove the original, prune old files
      archive_and_cleanup(csv_path)
      # Step 6: Log a summary (or optionally send email notifications)
      send_success_notification(processed_data.count, local_results, neon_results)

    rescue StandardError => e
      # Handle unexpected errors gracefully and let Sidekiq retry
      handle_error(e)
    end
  end

  private

  # --- Run the AppleScript to generate job_ids.csv ---
  def run_clickbot_script
    Rails.logger.info "[ClickbotWorker] Executing clickbot script..."

    # cd into clickbot project directory and run osascript
    Dir.chdir(CLICKBOT_PROJECT_DIR) do
      Rails.logger.info "[ClickbotWorker] Running: osascript #{SCRIPT_NAME}"

      # `system` returns true/false based on success
      result = system("osascript #{SCRIPT_NAME}")
      raise "Failed to execute clickbot script: osascript #{SCRIPT_NAME}" unless result
    end

    # Wait up to 60s for the CSV to show up on Desktop
    csv_path = File.join(DESKTOP_PATH, OUTPUT_FILENAME)
    wait_for_file(csv_path)

    Rails.logger.info "[ClickbotWorker] CSV generated at #{csv_path}"
    csv_path
  end

  # --- Wait until the file appears ---
  def wait_for_file(file_path, timeout: 60)
    start_time = Time.current
    until File.exist?(file_path)
      if Time.current - start_time > timeout
        raise "Timeout waiting for CSV file to be generated at #{file_path}"
      end
      Rails.logger.info "[ClickbotWorker] Waiting for file generation..."
      sleep 2
    end
    sleep 1 # brief pause to ensure file is fully written
  end

  # --- Parse and clean CSV rows ---
  def process_csv(csv_path)
    Rails.logger.info "[ClickbotWorker] Processing CSV data from #{csv_path}..."
    processed_data = []

    CSV.foreach(csv_path, headers: true) do |row|
      company_name = row["company"]&.strip

      # Skip if the company is in blacklist
      if Blacklist.exists?(name: company_name)
        Rails.logger.info "[ClickbotWorker] Skipping blacklisted company: #{company_name}"
        next
      end

      # Build a normalized record
      processed_record = {
        job_id: row["job_id"]&.strip,
        company: company_name,
        position: row["position"]&.strip,
        location: row["location"]&.strip,
        date_applied: parse_date(row["date_applied"]),
        status: row["status"]&.downcase&.strip || "pending",
        url: row["url"]&.strip,
        salary: parse_salary(row["salary"]),
        metadata: {
          source: "clickbot",
          imported_at: Time.current,
          raw_data: row.to_h
        }
      }

      # Only keep valid records
      next unless valid_record?(processed_record)

      # Create an ImportedJob record
      imported_job = ImportedJob.create!(
        job_id: processed_record[:job_id],
        connection_name: "clickbot", # adjust if you need a dynamic value
        job_title: processed_record[:position]
      )

      Rails.logger.info "[ClickbotWorker] ImportedJob created with ID: #{imported_job.id}"

      processed_data << processed_record
    end

    Rails.logger.info "[ClickbotWorker] Processed #{processed_data.count} valid records"
    processed_data
  end

  # --- Insert/update in local DB ---
  def seed_local_database(processed_data)
    Rails.logger.info "[ClickbotWorker] Seeding local database..."

    success_count = 0
    updated_count = 0
    error_records = []

    ActiveRecord::Base.transaction do
      processed_data.each do |record_data|
        begin
          job_app = JobApplication.find_or_initialize_by(job_id: record_data[:job_id])  # find or new
          is_new = job_app.new_record?

          # Assign attributes
          job_app.assign_attributes(
            company: record_data[:company],
            position: record_data[:position],
            location: record_data[:location],
            date_applied: record_data[:date_applied],
            status: record_data[:status],
            url: record_data[:url],
            salary: record_data[:salary],
            metadata: job_app.metadata.to_h.merge(record_data[:metadata])
          )

          if job_app.save
            is_new ? success_count += 1 : updated_count += 1
          else
            error_records << { data: record_data, errors: job_app.errors.full_messages }
          end
        rescue StandardError => e
          error_records << { data: record_data, error: e.message }
          Rails.logger.error "[ClickbotWorker] Error processing record: #{e.message}"
        end
      end
    end

    Rails.logger.info "[ClickbotWorker] Local DB: #{success_count} new, #{updated_count} updated"
    Rails.logger.warn "[ClickbotWorker] Errors: #{error_records.count}" if error_records.any?

    { success: success_count, updated: updated_count, errors: error_records }
  end

  # --- Push to Neon DB (remote Postgres) ---
  def push_to_neon_database(processed_data)
    Rails.logger.info "[ClickbotWorker] Pushing to Neon database..."

    neon_connection = ActiveRecord::Base.establish_connection(:production)  # switch to Neon
    success_count = 0
    batch_size = 100

    begin
      processed_data.each_slice(batch_size) do |batch|
        jobs_data = batch.map do |record|
          {
            job_id: record[:job_id],
            company: record[:company],
            position: record[:position],
            location: record[:location],
            date_applied: record[:date_applied],
            status: record[:status],
            url: record[:url],
            salary: record[:salary],
            metadata: record[:metadata].to_json,
            created_at: Time.current,
            updated_at: Time.current
          }
        end

        # Bulk upsert with conflict on job_id
        result = JobApplication.upsert_all(
          jobs_data,
          unique_by: :job_id,
          update_only: [ :company, :position, :location, :status, :url, :salary, :metadata, :updated_at ],
          returning: [ :id ]
        )

        success_count += result.rows.length
        sleep 0.1 # throttle to avoid overwhelming Neon
        Rails.logger.info "[ClickbotWorker] Pushed batch of #{batch.size} to Neon"
      end
    ensure
      ActiveRecord::Base.establish_connection(Rails.env.to_sym)  # return to default DB
    end

    Rails.logger.info "[ClickbotWorker] Neon DB: #{success_count} records synced"
    { success: success_count }
  end

  # --- Archive CSVs and cleanup ---
  def archive_and_cleanup(csv_path)
    timestamp = Time.current.strftime("%Y%m%d_%H%M%S")
    archive_filename = "job_ids_#{timestamp}.csv"
    archive_path = File.join(ARCHIVE_DIR, archive_filename)

    FileUtils.cp(csv_path, archive_path)    # copy to archive
    Rails.logger.info "[ClickbotWorker] Archived CSV to #{archive_path}"

    File.delete(csv_path)                   # remove original
    Rails.logger.info "[ClickbotWorker] Removed original CSV from desktop"

    cleanup_old_archives                    # purge >30 days old
  end

  def cleanup_old_archives
    cutoff_date = 30.days.ago
    Dir[File.join(ARCHIVE_DIR, "job_ids_*.csv")].each do |file|
      if File.mtime(file) < cutoff_date
        File.delete(file)
        Rails.logger.info "[ClickbotWorker] Deleted old archive: #{file}"
      end
    end
  end

  # --- Success summary ---
  def send_success_notification(total_count, local_results, neon_results)
    summary = {
      timestamp: Time.current,
      total_processed: total_count,
      local_db: {
        new: local_results[:success],
        updated: local_results[:updated],
        errors: local_results[:errors].count
      },
      neon_db: { synced: neon_results[:success] }
    }

    Rails.logger.info "[ClickbotWorker] Job completed successfully: #{summary.to_json}"
    # Optional: email summary to admins
  end

  # --- Error handler ---
  def handle_error(error)
    Rails.logger.error "[ClickbotWorker] Error: #{error.message}"
    Rails.logger.error error.backtrace.join("\n")
    raise error   # re-raise so Sidekiq can retry
  end

  # --- Helpers ---
  def valid_record?(record)
    record[:job_id].present? && record[:company].present?
  end

  def parse_date(date_string)
    return nil if date_string.blank?
    Date.parse(date_string)
  rescue Date::Error
    nil
  end

  def parse_salary(salary_string)
    return nil if salary_string.blank?
    salary_string.gsub(/[$,kK]/, "").to_f *
      (salary_string.downcase.include?("k") ? 1000 : 1)
  rescue
    nil
  end
end
