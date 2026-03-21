# Authentication

## Mechanism

Authentication uses the Rails 8 built-in generator output (`rails generate authentication`), which provides:

- `has_secure_password` on `User` (bcrypt password digest)
- A `Session` model linked to `User` (stores IP + user-agent)
- `Current` (ActiveSupport::CurrentAttributes) exposing `Current.session` and `Current.user` thread-locally
- An `Authentication` concern included in `ApplicationController`

## Single-User Design

The app is intentionally single-user. There is no registration UI. The sole admin account is created via `rails db:seed` using environment variables:

```bash
ADMIN_EMAIL=you@example.com ADMIN_PASSWORD=changeme bin/rails db:seed
```

Running seed when a user already exists is a no-op (`User.exists?` guard in `db/seeds.rb`).

## Session Cookie

On successful login, `start_new_session_for(user)` creates a `Session` record and stores its ID in a signed, `httponly`, `SameSite=Lax` permanent cookie named `session_id`.

On each request, `resume_session` reads this cookie and assigns `Current.session`. If no valid session exists, `request_authentication` redirects to `/session/new`.

## Route Protection

`ApplicationController` includes `Authentication`, which adds `before_action :require_authentication` globally. Public actions opt out with:

```ruby
allow_unauthenticated_access only: [:index, :show, :feed]
```

`authenticated?` is exposed as a `helper_method` for use in views (e.g., to show/hide Edit and Delete buttons).

## Relevant Files

| File | Role |
|------|------|
| `app/controllers/concerns/authentication.rb` | Core session logic |
| `app/controllers/sessions_controller.rb` | Login / logout |
| `app/controllers/passwords_controller.rb` | Password reset |
| `app/models/user.rb` | `has_secure_password`, email normalisation |
| `app/models/session.rb` | Session record |
| `app/models/current.rb` | Thread-local current user/session |
| `db/seeds.rb` | First-run admin creation |
| `db/migrate/*_create_users.rb` | Users table schema |
| `db/migrate/*_create_sessions.rb` | Sessions table schema |

## Password reset

- Rate limited (5 requests / 10 minutes) and always responds with a generic success message to avoid account discovery or griefing.
- Generates a single-use, 30-minute token stored as a SHA-256 digest (`password_reset_token_digest` + `password_reset_sent_at`). Tokens are cleared after a successful reset and all sessions are revoked.
- Reset links are emailed via `PasswordMailer` (`APP_HOST`/`APP_PROTOCOL` or `default_url_options[:host]` must be set). Tokens are also logged server-side for operational visibility.
