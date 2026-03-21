# microblog

A dead simple microblog built with Ruby on Rails 8.

## Features

- 🌍 **Public timeline** — all posts displayed in reverse chronological order
- 🔐 **Single-user authentication** — Rails 8 built-in auth with email/password
- ✍️ **140-character posts** — like the original Twitter
- 🃏 **Card-based UI** — clean Twitter-like post cards with a permalink share button
- 💅 **Tailwind CSS + DaisyUI** — beautiful, responsive UI components
- 📝 **HAML templates** — clean, concise HTML templating
- 🗄️ **SQLite** — simple, file-based database (no setup required)
- 📡 **RSS feed** — subscribe at `/feed.rss`

## Getting Started

### Prerequisites

- Ruby 3.2+
- Bundler
- Node.js (for Tailwind CSS build)

### Setup

```bash
bundle install
npm install
rails db:create db:migrate

# Create the admin user (set your own credentials)
ADMIN_EMAIL=you@example.com ADMIN_PASSWORD=your_password rails db:seed

# Build Tailwind CSS
rails tailwindcss:build

# Start the server
rails server
```

Then visit [http://localhost:3000](http://localhost:3000).

### Development

Use the `Procfile.dev` with foreman for live Tailwind CSS rebuilds:

```bash
bin/dev
```

### First Run

Run `rails db:seed` with environment variables to create your admin account:

```bash
ADMIN_EMAIL=you@example.com ADMIN_PASSWORD=your_secure_password rails db:seed
```

If `ADMIN_PASSWORD` is not set, a random password is generated and printed to the console.

## RSS Feed

Subscribe to the RSS feed at `/feed.rss`.

## Architecture

| Layer | Technology |
|-------|-----------|
| Framework | Rails 8.1 |
| Database | SQLite 3 |
| Auth | Rails 8 built-in (`has_secure_password`) |
| Templates | HAML |
| CSS | Tailwind CSS v4 + DaisyUI v5 |
| JS | Hotwire (Turbo + Stimulus) via Importmap |
| Asset pipeline | Propshaft |
