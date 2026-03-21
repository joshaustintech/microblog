# microblog

A dead simple microblog built with Ruby on Rails 8.

![Microblog homepage](https://github.com/user-attachments/assets/d31fccd7-5f52-41c7-9f17-d90dac67835d)

## Features

- 🌍 **Public timeline** — all posts in reverse chronological order, no login required to read
- 🔐 **Single-user auth** — Rails 8 built-in email/password login (`has_secure_password`)
- ✍️ **140-character posts** — enforced in both the model and the UI
- 🃏 **Card-based UI** — clean Twitter-like post cards; share button links to each post's permalink
- 💅 **Tailwind CSS v4 + DaisyUI v5** — utility-first CSS with ready-made components
- 📝 **HAML templates** — concise, whitespace-sensitive HTML templating throughout
- 🗄️ **SQLite** — single-file database; zero infrastructure needed
- 📡 **RSS feed** — machine-readable feed at `/feed.rss`

---

## Running Locally

### Prerequisites

| Tool | Version | How to check |
|------|---------|--------------|
| Ruby | ≥ 3.2 | `ruby --version` |
| Bundler | ≥ 2.4 | `bundle --version` |
| Node.js | ≥ 18 | `node --version` |
| npm | ≥ 9 | `npm --version` |
| SQLite 3 | ≥ 3.x | `sqlite3 --version` |

> **macOS shortcut:** `brew install ruby node sqlite3`  
> **Ubuntu shortcut:** `sudo apt install ruby-full nodejs npm sqlite3 libsqlite3-dev`

---

### 1 — Clone & install dependencies

```bash
git clone https://github.com/joshaustintech/microblog.git
cd microblog

# Ruby gems
bundle install

# Node packages (DaisyUI for Tailwind)
npm install
```

---

### 2 — Set up the database

```bash
# Create the SQLite databases and run all migrations
bin/rails db:create db:migrate
```

The databases live in `storage/development.sqlite3` and `storage/test.sqlite3`.

---

### 3 — Create your admin account

The app is single-user. Seed the first (and only) user with environment variables:

```bash
ADMIN_EMAIL=you@example.com ADMIN_PASSWORD=changeme bin/rails db:seed
```

| Variable | Default | Notes |
|----------|---------|-------|
| `ADMIN_EMAIL` | `admin@example.com` | Your login email |
| `ADMIN_PASSWORD` | *(auto-generated)* | If omitted, a random 16-char password is printed to stdout |

> **Tip:** If you forgot the password or want to reset it, truncate the users table and re-seed:
> ```bash
> bin/rails runner "User.destroy_all"
> ADMIN_EMAIL=you@example.com ADMIN_PASSWORD=newpassword bin/rails db:seed
> ```

---

### 4 — Build the CSS

Tailwind CSS scans your templates and generates an optimised stylesheet. Run this once before starting the server for the first time, and whenever you add new Tailwind classes:

```bash
bin/rails tailwindcss:build
```

---

### 5 — Start the server

**Option A — single process (simplest):**

```bash
bin/rails server
# or shorthand:
bin/rails s
```

**Option B — Foreman with live CSS rebuilds (recommended for development):**

```bash
bin/dev
```

`bin/dev` uses `Procfile.dev` to run both Puma and the Tailwind watcher simultaneously, so your stylesheet updates automatically as you edit templates.

---

### 6 — Open the app

Visit **[http://localhost:3000](http://localhost:3000)**.

Sign in at **[http://localhost:3000/session/new](http://localhost:3000/session/new)** using the credentials you set in step 3.

The RSS feed is available at **[http://localhost:3000/feed.rss](http://localhost:3000/feed.rss)**.

---

### All-in-one setup script

Copy-paste this block for a fresh setup:

```bash
bundle install
npm install
bin/rails db:create db:migrate
ADMIN_EMAIL=you@example.com ADMIN_PASSWORD=changeme bin/rails db:seed
bin/rails tailwindcss:build
bin/dev
```

---

## Project Structure

```
app/
├── controllers/
│   ├── concerns/authentication.rb   # Rails 8 session concern
│   ├── posts_controller.rb          # Public CRUD + RSS feed
│   └── sessions_controller.rb       # Login / logout
├── models/
│   ├── post.rb                      # 140-char validation, chronological scope
│   └── user.rb                      # has_secure_password
├── views/
│   ├── layouts/application.html.haml
│   └── posts/
│       ├── _post_card.html.haml     # Reusable post card partial
│       ├── _form.html.haml          # Shared new/edit form partial
│       └── feed.rss.builder         # RSS 2.0 feed
config/
├── routes.rb
└── database.yml                     # SQLite paths
db/
├── migrate/                         # Schema migrations
├── schema.rb
└── seeds.rb                         # First-run admin user creation
```

---

## Architecture

| Layer | Technology |
|-------|-----------|
| Framework | Rails 8.1 |
| Database | SQLite 3 (via `sqlite3` gem) |
| Auth | Rails 8 built-in (`has_secure_password`) |
| Templates | HAML (`haml-rails`) |
| CSS | Tailwind CSS v4 + DaisyUI v5 |
| JS | Hotwire (Turbo + Stimulus) via Importmap |
| Asset pipeline | Propshaft |
| CSS build | `tailwindcss-rails` (standalone binary) |

See the [`docs/`](docs/) folder for deeper dives into each area.

---

## For AI Agents

See [`AGENTS.md`](AGENTS.md) for a guide to the documentation in `docs/`.
