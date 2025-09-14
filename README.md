# EMC Backend

<img src="./x-images/schema.png" alt="schema" style="width:60%;">

A Rails API backend built with a **Neon-hosted PostgreSQL database**, **Action Mailer**, and **Sidekiq background jobs**.  

This project provides a secure, production-ready infrastructure for handling user accounts, email workflows, and background job processing.

---

## 🚀 Features

- **Database**
  - Neon PostgreSQL integration with SSL
  - Secure Rails credentials management
  - UUID primary keys and custom schema support
- **Email System**
  - Action Mailer setup with multiple templates
  - Welcome, password reset, order confirmation, verification, onboarding emails
  - HTML + text templates with responsive and dark mode support
- **Background Jobs**
  - Sidekiq integration with Redis
  - Automatic welcome email on user creation
  - Cron job scheduling for recurring workers
  - Sidekiq Web UI with Basic Auth
- **Testing**
  - RSpec with FactoryBot and Faker
  - Mailer previews at `/rails/mailers`
  - Background job specs using `rspec-sidekiq`
- **Security & CI**
  - Encrypted credentials
  - GitHub Actions workflow with Brakeman, RuboCop, and RSpec
- **Utilities**
  - CSV import system for blacklisted companies
  - Development tools: Letter Opener, Mailcatcher

---

## 🧑‍💻 Developer Onboarding

Follow these steps if you’re new to the project:

1. **Clone the repository**

    ```bash
    git clone git@github.com:A-Tribe-Called-Success/emc_backend.git
    cd emc-backend
    ```

1. **Install dependencies** (native or via Docker)

    -	Native:

      ```sh
      bundle install
      ```

    -	Docker (recommended):

    ```sh
    make up
    ```

1. **Set up credentials**

    ```sh
    EDITOR="code --wait" bin/rails credentials:edit
    ```

   - Add Neon DB credentials
   - Add Redis URL
   - Add SMTP credentials (for email delivery)
   - Add Sidekiq web UI login values (sidekiq:web_user, sidekiq:web_password)
      - Copy + paste the below, and replace the values with your own credentials:
  
        ```sh
        # +++++++++++++++++++++++++++
        # CHATGPT
        # +++++++++++++++++++++++++++
        openai:
          api_key: your-api-key
        # +++++++++++++++++++++++++++
        # NEON DB
        # +++++++++++++++++++++++++++
        neon:
          database: neondb
          username: db-username
          password: db-password
          host: db-host
          port: db-port
        # development:
        #   database_url: your-db-url-dev
        production:
          database_url: your-db-url
        # +++++++++++++++++++++++++++
        # MAILER
        # +++++++++++++++++++++++++++
        gmail:
          username: your-email@gmail.com # Gmail account used for sending mail
          app_password: your-app-specific-password # App-specific password (generated in Google account security settings)
        sendgrid:
          api_key: your-sendgrid-api-key # API key from SendGrid, used instead of a password for SMTP or API auth

        redis:
          url: redis://localhost:6379/1 # Redis URL for Sidekiq and cache
        sidekiq:
          web_user: example-user-name # basic auth user for the web UI
          web_password: example-secret # basic auth password for the web UI
        ```

1. **Prepare the database**

    ```sh
    rails db:{drop,create,migrate,seed}
    ```

1. **Run the app**
   - Native:

    ```sh
    bin/rails server
    bundle exec sidekiq -C config/sidekiq.yml
    ```

   - Docker:

    ```sh
    make up
    ```

1. **Verify everything works**

   - [Visit API](http://localhost:3000)
   - [Email previews](http://localhost:3000/rails/mailers)
   - [Sidekiq UI](http://localhost:3000/sidekiq)

---

## 📦 Installation

### Prerequisites

- Ruby 3.2+
- Rails 7+
- PostgreSQL (Neon or local)
- Redis (for Sidekiq)
- Node.js + Yarn (if using Rails assets)

### Setup (Native)

```sh
# Clone the repo
git clone https://github.com/your-org/emc-backend.git
cd emc-backend

# Install dependencies
bundle install

# Set up DB
bin/rails db:create db:migrate

# Set up credentials
EDITOR="code --wait" bin/rails credentials:edit

# Start services
bin/rails server
bundle exec sidekiq -C config/sidekiq.yml
```

---

## 🐳 Quick Start with Docker Compose (Optional)

Docker Compose provides a complete development environment without installing Ruby, PostgreSQL, or Redis on your machine. One command sets up everything.

### Docker Prerequisites

You only need:
- **Docker Desktop** installed ([Download here](https://www.docker.com/products/docker-desktop))
- This repository cloned to your machine

#### 1. Navigate to the Project

```bash
git clone https://github.com/your-org/emc-backend.git
cd emc-backend
```

#### 2. Create the Docker Compose File

Create a file named `docker-compose.yml` in the project root with this content:

```yaml
version: "3.9"
services:
  db:
    image: postgres:15
    environment:
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: postgres
      POSTGRES_DB: emc_backend_development
    ports:
      - "5432:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data

  redis:
    image: redis:7
    ports:
      - "6379:6379"
    volumes:
      - redis_data:/data

  web:
    build: .
    command: bash -c "bin/rails db:prepare && bin/rails server -b 0.0.0.0 -p 3000"
    volumes:
      - .:/app
      - bundle_cache:/bundle
    ports:
      - "3000:3000"
    depends_on:
      - db
      - redis
    environment:
      DATABASE_HOST: db
      REDIS_URL: redis://redis:6379/0
      RAILS_ENV: development

  sidekiq:
    build: .
    command: bundle exec sidekiq -C config/sidekiq.yml
    volumes:
      - .:/app
      - bundle_cache:/bundle
    depends_on:
      - db
      - redis
    environment:
      DATABASE_HOST: db
      REDIS_URL: redis://redis:6379/0
      RAILS_ENV: development

volumes:
  postgres_data:
  redis_data:
  bundle_cache:
```

#### 3. Create a Dockerfile

Create a file named `Dockerfile` in the project root:

```dockerfile
FROM ruby:3.2

# Install dependencies
RUN apt-get update -qq && apt-get install -y \
    nodejs \
    postgresql-client \
    build-essential \
    libpq-dev

# Set working directory
WORKDIR /app

# Install gems
COPY Gemfile Gemfile.lock ./
RUN bundle install

# Copy application code
COPY . .

# Expose port
EXPOSE 3000

# Start server
CMD ["rails", "server", "-b", "0.0.0.0"]
```

#### 4. Update Database Configuration

Edit `config/database.yml` to use Docker's database:

```yaml
default: &default
  adapter: postgresql
  encoding: unicode
  pool: <%= ENV.fetch("RAILS_MAX_THREADS") { 5 } %>
  host: <%= ENV['DATABASE_HOST'] || 'localhost' %>
  username: postgres
  password: postgres

development:
  <<: *default
  database: emc_backend_development

test:
  <<: *default
  database: emc_backend_test
```

#### 5. Start Everything

```bash
# Build and start all services (first time)
docker-compose up --build

# You'll see logs from all services
# Wait until you see: "Listening on http://0.0.0.0:3000"
```

#### 6. Verify Everything Works

Open these URLs in your browser:

| Service | URL | What You Should See |
|---------|-----|---------------------|
| **Rails API** | http://localhost:3000 | Rails welcome page or API response |
| **Email Previews** | http://localhost:3000/rails/mailers | List of email templates |
| **Sidekiq Dashboard** | http://localhost:3000/sidekiq | Background job dashboard |

#### What Docker Compose Does For You

When you run `docker-compose up`, it automatically:

1. **Downloads and starts PostgreSQL** - No need to install PostgreSQL
2. **Downloads and starts Redis** - No need to install Redis  
3. **Builds your Rails app** - Installs all gems and dependencies
4. **Creates the database** - Runs migrations automatically
5. **Starts the Rails server** - Available at localhost:3000
6. **Starts Sidekiq** - Processes background jobs
7. **Networks everything** - Services can talk to each other
8. **Syncs your code** - Changes you make locally appear instantly

All of this happens with just one command, and you don't need Ruby, Rails, PostgreSQL, or Redis installed on your computer!

---

## 📧 Email Setup

- Development:
   - Uses Gmail SMTP (config in `config/environments/development.rb`)
   - Preview emails at http://localhost:3000/rails/mailers

- Production:
  - Uses SendGrid/Mailgun (config in `config/environments/production.rb`)
  - Add credentials to `config/credentials.yml.enc`

---

## 🗄 Blacklist Import

Blacklist company names are stored in the blacklisted_companies table.

Run the import rake task: `bin/rails blacklist:import`

- Default path: `~/Desktop/blacklist_companies.csv`
- Handles BOM, whitespace, and casing
- Skips duplicates automatically

---

## 🔄 Background Jobs

### Example Worker

  ```ruby
  class EmailWorker
    include Sidekiq::Worker

    def perform(user_id)
      user = User.find_by(id: user_id)
      return unless user&.email.present?
      UserMailer.welcome_email(user).deliver_now
    end
  end
  ```

### Start Workers

```sh
bundle exec sidekiq -C config/sidekiq.yml
```

### Sidekiq Web UI

- Visit: http://localhost:3000/sidekiq
- Login with credentials in `config/credentials.yml.enc`

---

## 🧪 Testing

- Run the full test suite: `bundle exec rspec`

---

## 📂 Key Files

| File Name | Purpose|
|--|--|
| `config/database.yml` | Neon DB config |
| `config/credentials.yml.enc` | Rails encrypted credentials |
| `app/mailers/user_mailer.rb` | Email logic |
| `app/workers/*` | Sidekiq workers |
| `test/factories/users.rb` | Factories with Faker |
| `test/mailers/previews/user_mailer_preview.rb` | Email previews |

---

## 🛑 Troubleshooting

**Database (Neon/Postgres)**

- Verify `config/database.yml` has `sslmode=require`
- Add DB creds via `rails credentials:edit`
- For Docker, check `db` container health (`docker ps`)

**Redis / Sidekiq**

- Ensure Redis is running (`docker-compose ps redis`)
- Confirm `REDIS_URL` in credentials

**Sidekiq Web UI**

- Check `sidekiq:web_user` / `sidekiq:web_password` in credentials
- Restart Rails after updates

**Mailer (development)**

- Add Gmail/SMTP creds to credentials
- If blocked: enable App Passwords or use Mailcatcher  
  
  ```bash
  gem install mailcatcher
  mailcatcher
  open http://127.0.0.1:1080
  ```

**RSpec DB Errors**

- Run `bin/rails db:test:prepare`
- Ensure Postgres is running (or Docker db healthy)

**Credentials Editing**

- Set editor: `EDITOR="code --wait" bin/rails credentials:edit`
- Or fallback: `EDITOR="nano" bin/rails credentials:edit`

---

## ✅ End Result

- Secure Neon database connection
- Professional email workflows
- Responsive HTML templates
- Background jobs with Sidekiq
- CI pipeline with linting and security checks
- CSV import system for blacklists

Everything is production-ready and aligned with Rails best practices.

---

## 🛣 Project Roadmap

- TBD

---

## 📄 License

This project is for internal purposes only. The original website design and content belong to Engineer My Career.