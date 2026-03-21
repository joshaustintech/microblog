# Views & Templates

## Template Engine

All HTML templates use **HAML** (`haml-rails` gem). There are no `.erb` files under `app/views/` (the default ERB layout was replaced with `application.html.haml` during setup).

HAML key syntax reminders:
- `%tag` → `<tag>`
- `.class` → `<div class="class">`
- `=` → output Ruby expression (escaped)
- `-` → execute Ruby (no output)
- Indentation defines nesting (2-space indent)

---

## Layout: `app/views/layouts/application.html.haml`

Renders on every page. Includes:

- `<head>` with `csrf_meta_tags`, Tailwind stylesheet, importmap JS tags, and an RSS `<link>` autodiscovery tag
- DaisyUI `navbar` with the site title, a "New Post" button (authenticated only), and Sign In / Sign Out
- Flash notice/alert rendered as DaisyUI `alert` components
- `= yield` in a `container mx-auto max-w-2xl` div

---

## Partials

### `posts/_post_card.html.haml`

Reusable post card used on both the index page and the individual post show page.

**Local variable:** `post`

Renders:
- Post content (`post.content`)
- Formatted timestamp (`post.created_at`)
- Edit + Delete buttons (shown only when `authenticated?`)
- Share button — a link to `post_path(post)` (the permalink), always visible

### `posts/_form.html.haml`

Shared form for the New Post and Edit Post pages. Eliminates duplication between `new.html.haml` and `edit.html.haml`.

**Local variables:**

| Variable | Type | Description |
|----------|------|-------------|
| `post` | Post | The model object (`@post`) |
| `cancel_path` | String/path | Where "Cancel" links to (`root_path` for new, `post_path` for edit) |
| `submit_label` | String | Submit button text (`"Publish"` or `"Update"`) |

---

## Page Views

| File | Route | Auth required |
|------|-------|---------------|
| `posts/index.html.haml` | `GET /` | No |
| `posts/show.html.haml` | `GET /posts/:id` | No |
| `posts/new.html.haml` | `GET /posts/new` | Yes |
| `posts/edit.html.haml` | `GET /posts/:id/edit` | Yes |
| `sessions/new.html.haml` | `GET /session/new` | No |

---

## CSS & Styling

Tailwind utility classes and DaisyUI component classes are used directly in HAML.  
Classes containing `/` (e.g., `text-base-content/50`) must be written as a hash attribute to avoid HAML parsing them as a comment:

```haml
-# ❌ HAML parses the / as an escape
%span.text-base-content\/50 …

-# ✅ Use hash syntax instead
%span{class: "text-base-content/50"} …
```
