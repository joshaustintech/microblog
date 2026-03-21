# Configuration & Environment Variables

## Environment Variables

| Variable | Used in | Default | Description |
|----------|---------|---------|-------------|
| `ADMIN_EMAIL` | `db/seeds.rb` | `admin@example.com` | Email for the single admin account |
| `ADMIN_PASSWORD` | `db/seeds.rb` | *(random 16-char)* | Password for the admin account. If unset, a random password is generated and printed to stdout |
| `RAILS_ENV` | Rails internals | `development` | `development`, `test`, or `production` |
| `SECRET_KEY_BASE` | `config/credentials.yml.enc` | from `master.key` | Cookie signing key; auto-managed by Rails credentials |
| `DATABASE_URL` | Active Record | from `config/database.yml` | Override the SQLite path (rarely needed) |
| `MAILER_FROM` | `ApplicationMailer` | `no-reply@microblog.local` | From-address for outbound email |
| `APP_HOST` | `PasswordMailer` | `localhost` | Host used to build absolute URLs in reset emails |
| `APP_PROTOCOL` | `PasswordMailer` | `https` | Protocol used to build absolute URLs in reset emails |

## Rails Credentials

Sensitive values (e.g., `secret_key_base`) are stored in `config/credentials.yml.enc`, encrypted with `config/master.key`.

- `config/master.key` is **gitignored** — never commit it.
- On a fresh clone, generate a new key with `bin/rails credentials:edit`.
- In production (e.g., Docker / Kamal), set `RAILS_MASTER_KEY` as an environment variable.

## database.yml

SQLite databases are stored under `storage/`:

```yaml
development:
  database: storage/development.sqlite3

test:
  database: storage/test.sqlite3

production:
  database: storage/production.sqlite3
```

All SQLite files under `storage/` are gitignored.

## Tailwind CSS Build

Tailwind is built via the `tailwindcss-rails` standalone binary. The entry file is `app/assets/tailwind/application.css`:

```css
@import "tailwindcss";
@plugin "daisyui";
```

DaisyUI is installed as an npm package (`npm install`). The Tailwind binary resolves it from `node_modules/`.

The compiled output goes to `app/assets/builds/tailwind.css` (gitignored). Run:

```bash
bin/rails tailwindcss:build         # one-off build
bin/dev                             # build + watch (via Foreman + Procfile.dev)
```

### CI / Docker gotchas (postmortem guardrails)

- When adding security tools like `bundler-audit`, always update the lockfile with its dependencies (`bundle update bundler-audit`) so the lock includes `bundler (>= 1.2.0)`; otherwise `bundle install --deployment` fails in CI. The lockfile in this repo already contains the correct entry.
- Docker builds precompile assets. Because `app/assets/tailwind/application.css` imports `@plugin "daisyui"`, the build stage must run `npm ci` before `rails assets:precompile` so the plugin exists in `node_modules/`. The Dockerfile now installs `nodejs`/`npm` and runs `npm ci`; keep this in place when editing the Dockerfile.

## Content Security Policy

A relaxed CSP is defined in `config/initializers/content_security_policy.rb`. In production, tighten the policy to match your deployment environment.
