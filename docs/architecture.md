# Architecture

## Overview

Microblog is a single-user Rails 8 application with a minimal dependency footprint. It stores all data in a single SQLite file and has no external services.

## Request Lifecycle

```
Browser → Puma (web server)
        → Rails router (config/routes.rb)
        → ApplicationController (includes Authentication concern)
        → PostsController / SessionsController
        → Post / User / Session models (Active Record → SQLite)
        → HAML view rendered with Propshaft-served Tailwind CSS
        → HTML response
```

## Tech Stack

| Layer | Choice | Why |
|-------|--------|-----|
| Framework | Rails 8.1 | Built-in auth generator, solid defaults |
| Database | SQLite 3 | Zero-config, file-based, single-user workload |
| Auth | `has_secure_password` + Rails 8 `Authentication` concern | No extra gems |
| Templates | HAML via `haml-rails` | Concise, indentation-driven HTML |
| CSS | Tailwind CSS v4 + DaisyUI v5 | Utility-first + pre-built components |
| JS | Hotwire (Turbo + Stimulus) via Importmap | Rails default, no Node build step for JS |
| CSS build | `tailwindcss-rails` standalone binary | No separate Node/npm build step for CSS |
| Asset pipeline | Propshaft | Rails 8 default, replaces Sprockets |

## Directory Map

```
app/
  assets/
    tailwind/application.css   ← Tailwind entry (imports tailwindcss + @plugin "daisyui")
    builds/                    ← compiled tailwind.css (gitignored, built at deploy)
  controllers/
    concerns/authentication.rb ← session cookie helpers
    application_controller.rb  ← includes Authentication
    posts_controller.rb        ← all post logic + RSS
    sessions_controller.rb     ← login/logout
    passwords_controller.rb    ← password reset (Rails 8 scaffold, unused in practice)
  models/
    post.rb                    ← validates :content (presence, 140-char max)
    user.rb                    ← has_secure_password, normalises email
    session.rb                 ← belongs_to :user
    current.rb                 ← CurrentAttributes (thread-local session/user)
  helpers/
    application_helper.rb      ← relative_time helper (Twitter-style: "2m", "4h", "21 Mar")
  views/
    layouts/application.html.haml
    posts/
      _post_card.html.haml     ← tweet-style row; used on index + show
      _form.html.haml          ← shared new/edit compose form; DRY
      index / show / new / edit / feed.rss.builder
    sessions/new.html.haml     ← login form
config/
  routes.rb
  database.yml                 ← SQLite paths under storage/
  importmap.rb                 ← JS pin map
db/
  migrate/                     ← CreateUsers, CreateSessions, CreatePosts
  schema.rb
  seeds.rb                     ← first-run admin user
```
