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
- Sticky top header with the site title and Sign In / Sign Out
- Flash notice/alert rendered inline (tinted bar above the feed)
- `= yield` inside a centered `max-w-[600px]` column with left/right borders (Twitter-style feed column)

---

## Partials

### `posts/_post_card.html.haml`

Reusable tweet-style row used on both the index page and the individual post show page.

**Local variable:** `post`

Renders:
- Avatar circle (blue "M") on the left
- "Microblog · `<relative time>`" header using the `relative_time` helper
- Post content (`post.content`)
- Action row: Edit + Delete links (shown only when `authenticated?`), Share link (always visible)

### `posts/_form.html.haml`

Shared form for the New Post and Edit Post pages. Eliminates duplication between `new.html.haml` and `edit.html.haml`.

**Local variables:**

| Variable | Type | Description |
|----------|------|-------------|
| `post` | Post | The model object (`@post`) |
| `cancel_path` | String/path | Where "Cancel" links to (`root_path` for new, `post_path` for edit) |
| `submit_label` | String | Submit button text (`"Post"` for new, `"Update"` for edit) |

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

Two types of class values that cause HAML parsing errors when used in **dot-class notation** — always use `{class: "..."}` hash syntax for these:

### Classes containing `/` (opacity modifier)

HAML interprets the `/` as an escape sequence:

```haml
-# ❌ HAML parses / as an escape
%span.text-base-content\/50 …

-# ✅ Use hash syntax instead
%span{class: "text-base-content/50"} …
```

### Classes containing `[` or `]` (arbitrary values)

HAML interprets `[...]` as a Ruby object reference for generating element IDs:

```haml
-# ❌ HAML tries to evaluate [600px] as a Ruby object reference
.max-w-[600px].mx-auto …

-# ✅ Use hash syntax instead
%div{class: "max-w-[600px] mx-auto"} …
```

This also applies to arbitrary values like `min-h-[calc(100vh-56px)]`, `w-[42px]`, etc.

### Primary colour

The Twitter-blue primary colour is set in `app/assets/tailwind/application.css` via a DaisyUI theme override:

```css
[data-theme="light"] {
  --color-primary: oklch(0.64 0.17 231);   /* ≈ #1d9bf0 Twitter blue */
  --color-primary-content: oklch(1 0 0);   /* white text on primary */
}
```
