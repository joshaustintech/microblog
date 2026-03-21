# RSS Feed

## URL

```
GET /feed.rss
```

This route always responds with `application/rss+xml`. It does not require authentication.

## Auto-discovery

The layout (`app/views/layouts/application.html.haml`) includes an autodiscovery `<link>` tag so RSS readers can detect the feed automatically:

```html
<link rel="alternate" type="application/rss+xml" title="Microblog RSS Feed" href="/feed.rss">
```

## Feed Contents

The feed contains all posts in reverse chronological order (same as the homepage). Each `<item>` includes:

| Field | Source |
|-------|--------|
| `<title>` | First 50 characters of post content |
| `<description>` | Full post content |
| `<pubDate>` | `post.created_at` in RFC 822 format |
| `<guid>` | Permalink URL (`post_url(post)`) |
| `<link>` | Same as `<guid>` |

## Implementation

The feed is rendered by `app/views/posts/feed.rss.builder` using Rails' built-in `xml.instruct!` Builder DSL. The controller action is:

```ruby
def feed
  @posts = Post.chronological
  respond_to do |format|
    format.rss { render layout: false }
  end
end
```

The route is declared with `defaults: { format: :rss }` so the `.rss` extension in the URL automatically selects the RSS format without needing a query string.
