# Changelog - EMC Backend

## [Added] Rails & Neon Database Setup

- Connected Rails PostgreSQL app to Neon DB
- Configured `database.yml` for Neon connection with SSL (`sslmode=require`)
- Implemented Rails credentials for secure database passwords
- Created connection testing methods
- Set up development and production environments

## [Added] Credentials Management

- Configured `EDITOR="code --wait" rails credentials:edit`
- Added Neon database URLs to encrypted credentials
- Established environment-specific credentials structure

## [Added] Action Mailer Implementation

### Infrastructure

- Set up Action Mailer in Rails API-only app
- Generated `UserMailer` with emails: Welcome, Password reset, Order confirmation, Account verification, Onboarding reminder

### Configuration

- Configured SMTP (development with Gmail, production with SendGrid/Mailgun)
- Added email credentials to Rails credentials
- Set up delivery methods

### Templates

- Created HTML and text email templates
- Designed modern welcome email with gradient headers, user info cards, feature cards, responsive layout, and dark mode support

## [Added] Testing & Preview Setup

- Installed FactoryBot and Faker
- Created comprehensive `User` factory with traits and dynamic Faker data
- Fixed mailer preview errors
- Added `UserMailerPreview` with preview methods for all emails
- Configured `/rails/mailers` previews
- Added OpenStruct support for test data

## [Enhanced] User Model

- Supported UUID primary keys and custom schema
- Added helper methods (`name`, `full_name`, `display_name`)
- Added virtual attributes for password reset and verification tokens

## [Added] Development Tools

- Documented terminal commands (generation, directory creation, templates, bundle install, migrations, tests)
- Configured email testing tools (Letter Opener, Mailcatcher, Rails console, Sidekiq background jobs)

## [Decisions] Architecture

- Email templates remain in backend
- Secure credential management
- Background job processing with Sidekiq
- Proper separation of concerns
- Responsive, cross-client email design
- API controllers for triggering emails with JSON responses and error handling

## [Key Files]

- `config/database.yml` (Neon DB configuration)
- `config/credentials.yml.enc` (encrypted credentials)
- `app/mailers/user_mailer.rb` (main mailer class)
- `app/views/user_mailer/*.erb` (HTML & text templates)
- `test/factories/users.rb` (user factory)
- `test/mailers/previews/user_mailer_preview.rb` (email previews)
- `app/controllers/api/v1/*_controller.rb` (API endpoints)

## [Enhanced] Specs & Models

- Fixed failing RSpec matchers
- Cleaned up `user_spec.rb` and `account_spec.rb`
- Adjusted `User` associations
- Added factories with Faker for all models
- Seeded `User` and `Order` records

## [CI/Lint/Security]

- Addressed RuboCop failures (exit code 2, auto-correct flags)
- Updated GitHub Actions workflow:
  - Brakeman (security)
  - RuboCop (lint)
  - RSpec (with Postgres + `db:prepare`)
- Upgraded Brakeman to v7.1.0

## [Added] Background Jobs with Sidekiq

- Installed Sidekiq with Redis via Rails credentials
- Configured `config.active_job.queue_adapter = :sidekiq`
- Created `EmailWorker` and `WelcomeEmailJob`
- Hooked into `User` model with `after_commit`
- Added `welcome_emailed_at` column
- Configured `config/sidekiq.yml` for concurrency and queues
- Discussed retries, dead jobs, and monitoring

## [Added] Sidekiq Web UI

- Mounted `Sidekiq::Web` in routes
- Secured with Basic Auth (Rails credentials)
- Fixed CSRF/session issues in API-only mode
- Documented access steps (start Sidekiq, start Rails, visit `/sidekiq`)

## [Testing Jobs]

- Deprecated `sidekiq-testing` → switched to `rspec-sidekiq` + built-in `Sidekiq::Testing`
- Added specs for enqueuing jobs
- Covered ActiveJob testing when using `perform_later`

## [Added] Worker Setup & Cron Jobs

- Configured Sidekiq with daily cron schedule
- Added `ClickbotWorker` to run AppleScript, parse CSV, seed DB, push to Neon, archive files, and handle errors

## [Data Handling]

- Normalized CSV parsing (handled BOM, casing, whitespace)
- Implemented validation helpers for salary and date parsing

## [Added] Blacklist

- Created `blacklisted_companies` table with unique case-insensitive index
- Added `blacklist:import` rake task (imports CSV, handles BOM, skips duplicates)
- Documented usage via `bin/rails blacklist:import`

## [Docs]

- Documented CSV import usage and behavior
- Documented Sidekiq Web UI setup and login
- Documented job creation and testing

---

**End Result**  
A production-ready Rails API with:

- Secure Neon database connection  
- Professional email system with templates  
- Dynamic test data factories  
- Email preview and background job processing  
- CI with linting and security checks  
- Sidekiq workers, cron jobs, and Web UI  
- Blacklist import system with rake task  