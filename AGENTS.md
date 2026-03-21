# AGENTS.md — Documentation Guide for AI Agents

This file is the entry point for AI coding agents (GitHub Copilot, Cursor, Claude, GPT, etc.) working on this repository. It lists every document in the [`docs/`](docs/) folder and explains what context each one provides.

---

## Table of Contents

| Document | What it covers |
|----------|---------------|
| [`docs/architecture.md`](docs/architecture.md) | Full tech stack, request lifecycle, directory map, and rationale for every technology choice |
| [`docs/authentication.md`](docs/authentication.md) | How the Rails 8 session-based auth works, the single-user design, cookie strategy, and which files are relevant |
| [`docs/models.md`](docs/models.md) | Database schema for `Post`, `User`, and `Session`; validations, scopes, and relationships |
| [`docs/views.md`](docs/views.md) | HAML template engine usage, layout structure, reusable partials (`_post_card`, `_form`), and a note on Tailwind `/` class escaping |
| [`docs/configuration.md`](docs/configuration.md) | All environment variables, Rails credentials, `database.yml` paths, Tailwind build pipeline, and CSP |
| [`docs/rss.md`](docs/rss.md) | RSS feed URL, autodiscovery tag, feed contents, and the Builder template implementation |

---

## Quick Orientation for Agents

- **Framework:** Ruby on Rails 8.1, single-user microblog
- **Database:** SQLite (no external DB server needed)
- **Templates:** HAML (`.html.haml`) — *not* ERB
- **Styling:** Tailwind CSS v4 utility classes + DaisyUI v5 component classes
- **Auth:** Rails 8 built-in `Authentication` concern + `has_secure_password`; no Devise or other auth gems
- **No test directory** exists yet — add tests under `test/` following Rails Minitest conventions
- **DRY pattern:** Shared view partials live in `app/views/posts/` (`_post_card.html.haml`, `_form.html.haml`)
- **Post limit:** 140 characters, validated in `Post` model and enforced via `maxlength` in the form partial

### Common tasks

| Task | Where to look |
|------|--------------|
| Add a new public page | `config/routes.rb` + new controller action + HAML view |
| Change post card appearance | `app/views/posts/_post_card.html.haml` |
| Change the form layout | `app/views/posts/_form.html.haml` |
| Add a new model | `bin/rails generate model …` then migrate |
| Change auth logic | `app/controllers/concerns/authentication.rb` |
| Update the RSS feed | `app/views/posts/feed.rss.builder` |
| Change Tailwind/DaisyUI theme | `app/assets/tailwind/application.css` + DaisyUI theme docs |
| Reset admin password | `bin/rails runner "User.destroy_all"` then re-seed |
