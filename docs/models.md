# Data Models

## Post

**Table:** `posts`

| Column | Type | Constraints |
|--------|------|-------------|
| `id` | integer | PK, auto-increment |
| `content` | string | NOT NULL (validated), max 140 chars |
| `created_at` | datetime | auto |
| `updated_at` | datetime | auto |

### Validations

```ruby
validates :content, presence: true, length: { maximum: 140 }
```

The `maxlength: 140` HTML attribute is also set on the textarea, giving immediate browser-side feedback before the form is submitted.

### Scopes

```ruby
scope :chronological, -> { order(created_at: :desc) }
```

Used in both `PostsController#index` and `PostsController#feed`.

---

## User

**Table:** `users`

| Column | Type | Constraints |
|--------|------|-------------|
| `id` | integer | PK |
| `email_address` | string | NOT NULL, UNIQUE |
| `password_digest` | string | NOT NULL (bcrypt hash) |
| `created_at` | datetime | auto |
| `updated_at` | datetime | auto |

`has_secure_password` adds `password` / `password_confirmation` virtual attributes and the `authenticate_by` class method used in `SessionsController`.

Email is normalised (stripped, downcased) via `normalizes :email_address`.

---

## Session

**Table:** `sessions`

| Column | Type | Constraints |
|--------|------|-------------|
| `id` | integer | PK |
| `user_id` | integer | FK → users, NOT NULL |
| `ip_address` | string | nullable |
| `user_agent` | string | nullable |
| `created_at` | datetime | auto |
| `updated_at` | datetime | auto |

A new `Session` row is inserted on every successful login. The row's `id` is stored in a signed cookie. Logging out destroys the row.

---

## Relationships

```
User  has_many  Sessions  (dependent: :destroy)
Session  belongs_to  User
```
