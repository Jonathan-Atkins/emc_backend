# EMC Backend

![schema](./x-images/schema.png)

## ✅ Rails & Neon Database Setup

### Database Configuration

- [x] Connected Rails PostgreSQL app to Neon DB
- [x] Configured `database.yml` for Neon connection
- [x] Set up SSL requirements (`sslmode=require`)
- [x] Implemented Rails credentials for secure database passwords
- [x] Created connection testing methods
- [x] Set up both development and production environments

### Credentials Management

- [x] Configured `EDITOR="code --wait" rails credentials:edit`
- [x] Added Neon database URLs to encrypted credentials
- [x] Set up environment-specific credentials structure

## ✅ Action Mailer Implementation

### Mailer Infrastructure

- [x] Set up Action Mailer for Rails API-only app
- [x] Generated `UserMailer` with multiple email types:
  - Welcome email
  - Password reset
  - Order confirmation
  - Account verification
  - Onboarding reminder

### Email Configuration

- [x] Configured SMTP settings for development (Gmail)
- [x] Configured SMTP settings for production (SendGrid/Mailgun)
- [x] Added email credentials to Rails credentials file
- [x] Set up email delivery methods

### Templates & Views

- [x] Created mailer directory structure
- [x] Built HTML email templates
- [x] Built text email templates
- [x] Created beautiful, modern welcome email with:
  - Gradient headers
  - User info cards
  - Feature cards
  - Mobile responsive design
  - Dark mode support

## ✅ Testing & Preview Setup

### FactoryBot & Faker

- [x] Installed and configured FactoryBot Rails
- [x] Added Faker gem for dynamic test data
- [x] Created comprehensive User factory with:
  - UUID text IDs support
  - All user attributes (first_name, last_name, preferred_name, etc.)
  - Multiple traits (onboarded, with_reset_token, minimal, etc.)
  - Dynamic Faker data generation
  - Logical consistency checks

### Mailer Previews

- [x] Fixed "undefined method" errors
- [x] Set up `UserMailerPreview` class
- [x] Created preview methods for all email types
- [x] Configured preview URLs (`/rails/mailers`)
- [x] Added OpenStruct support for test data

## ✅ User Model Enhancements

### Schema Understanding

- [x] Worked with custom User schema:
  - Text-based UUID primary keys
  - Separate first_name/last_name/preferred_name fields
  - JSON onboarding_data
  - Array job_titles field

### Helper Methods

- [x] Added display name methods (`name`, `full_name`, `display_name`)
- [x] Added virtual attributes for password reset tokens
- [x] Added virtual attributes for verification tokens

## ✅ Development Tools

### Terminal Commands Provided

- [x] Complete list of generation commands
- [x] Directory creation commands
- [x] Template file creation commands
- [x] Bundle and gem installation commands
- [x] Database migration commands
- [x] Testing commands

### Email Testing Tools

- [x] Letter Opener setup for development
- [x] Mailcatcher configuration option
- [x] Rails console testing methods
- [x] Sidekiq background job configuration

## ✅ Architecture Decisions

### Best Practices Implemented

- [x] Email templates stay in backend (not frontend)
- [x] Secure credential management
- [x] Background job processing with Sidekiq
- [x] Proper separation of concerns
- [x] Mobile-responsive email design
- [x] Cross-client email compatibility

### API Integration

- [x] Created API controllers for triggering emails
- [x] Set up proper JSON responses
- [x] Error handling for email delivery
- [x] Frontend URL configuration for email links

## 📋 Key Files Created/Modified

1. `config/database.yml` - Neon DB configuration
2. `config/credentials.yml.enc` - Encrypted credentials
3. `app/mailers/user_mailer.rb` - Main mailer class
4. `app/views/user_mailer/*.html.erb` - HTML templates
5. `app/views/user_mailer/*.text.erb` - Text templates
6. `test/factories/users.rb` - User factory with Faker
7. `test/mailers/previews/user_mailer_preview.rb` - Email previews
8. `app/controllers/api/v1/*_controller.rb` - API endpoints

## 🎯 End Result

A fully functional Rails API with:

- ✅ Secure Neon database connection
- ✅ Professional email system
- ✅ Beautiful, responsive email templates
- ✅ Dynamic test data generation
- ✅ Email preview system
- ✅ Background job processing
- ✅ Complete testing infrastructure

---

## ✅ Specs & Models

- Fixed failing RSpec matchers (indexes, with_name, db_column types).
- Cleaned up `user_spec.rb` (fixed missing braces in `have_many` lines).
- Cleaned up `account_spec.rb` index tests.
- Added/adjusted `User` model associations (`has_many ... foreign_key 'user_id'`).
- Discussed factories with Faker for all models.
- Created seeds for `User` and `Order`.


## ✅ CI / Linting / Security

- RuboCop failures → explained exit code `2`, showed auto-correct options (`-A` vs `-a`).
- Updated GitHub Actions workflow:
  - **Brakeman** (security scan).
  - **RuboCop** (lint).
  - **RSpec** (with Postgres service + db:prepare).
- Explained how to update Brakeman (to latest version 7.1.0).

## ✅ Background Jobs (Sidekiq)

- Installed and configured **Sidekiq** with Redis via Rails credentials.
- Set `config.active_job.queue_adapter = :sidekiq`.
- Added `config/initializers/sidekiq.rb`.
- Built **WelcomeEmailWorker** and **WelcomeEmailJob**.
- Hooked into `User` model with `after_commit on: :create` to enqueue welcome email.
- Added optional `welcome_emailed_at` column for idempotency.
- Discussed Sidekiq queue config (`config/sidekiq.yml` with concurrency/queues).
- Covered retries, dead jobs, and monitoring.

## ✅ Sidekiq Web UI

- Mounted `Sidekiq::Web` in `routes.rb`.
- Added Basic Auth using Rails credentials (`sidekiq:web_user`, `sidekiq:web_password`).
- Solved **CSRF/session issue** in API-only mode:
  - **Best practice** → mount Sidekiq Web with its own cookie session (Option A).
- Confirmed login prompt in browser comes from those credentials.

### Accessing the UI

- Start Sidekiq in one terminal:
  
  ```bash
  bundle exec sidekiq -C config/sidekiq.yml
  ```
  
- Start Rails server in another terminal:
  
  ```bash
  bin/rails server
  ```

- Visit [http://localhost:3000/sidekiq](http://localhost:3000/sidekiq) in your browser.
- Log in using credentials stored in `config/credentials.yml.enc` under `sidekiq:web_user` and `sidekiq:web_password`.

## ✅ Testing Jobs

- Clarified `sidekiq-testing` gem is deprecated.
- Recommended `rspec-sidekiq` + built-in `Sidekiq::Testing`.
- Example specs: `expect { create(:user) }.to change(WelcomeEmailWorker.jobs, :size).by(1)`.
- Mentioned ActiveJob testing if using `perform_later`.

## 🚀 How to Create a Job

### Example Worker

```ruby
# app/workers/welcome_email_worker.rb
class WelcomeEmailWorker
  include Sidekiq::Worker
  sidekiq_options queue: :default, retry: 5

  def perform(user_id)
    user = User.find_by(id: user_id)
    return unless user&.email.present?

    UserMailer.welcome_email(user).deliver_now
  end
end
```

### Trigger Job on User Creation

```ruby
# app/models/user.rb
class User < ApplicationRecord
  after_commit :enqueue_welcome_email, on: :create

  private

  def enqueue_welcome_email
    WelcomeEmailWorker.perform_async(id)
  end
end
```

### Enqueue Manually

```ruby
WelcomeEmailWorker.perform_async(user.id)
WelcomeEmailWorker.perform_in(10.minutes, user.id) # delayed
```

---

Everything is production-ready and follows Rails best practices!

