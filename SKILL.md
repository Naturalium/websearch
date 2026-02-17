---
name: websearch
description: Search the web and read page content using DuckDuckGo + Playwright Chromium (no API key required).
metadata:
  { "openclaw": { "emoji": "\uD83D\uDD0D", "requires": { "bins": ["websearch"] } } }
---

# websearch (OpenClaw Skill)

Search the internet and fetch web page content without any API keys.

## Commands

```bash
# Text search (DuckDuckGo)
websearch "query"
websearch "query" -n 10
websearch "query" --news
websearch "query" --region kr-kr
websearch "query" --json

# Fetch & read a web page (Playwright Chromium)
websearch --fetch URL
websearch --fetch URL --screenshot /tmp/shot.png
```

## When to use

- **Search**: Use `websearch "query"` for general web searches.
- **Fetch**: Use `websearch --fetch URL` when a user provides a URL or when you need to read the actual content of a web page (e.g., YouTube view count, article text, API response).
- **News**: Use `websearch "query" --news` for time-sensitive news queries.

## Important

- The built-in `web_search` tool is **DISABLED**. Always use the `websearch` CLI via the `exec` tool instead.
- When a user provides a URL, **always use `--fetch`** to read the page content directly.
