---
name: websearch
description: Search the web and read page content using DuckDuckGo + Playwright Chromium (no API key required).
metadata:
  { "openclaw": { "emoji": "\uD83D\uDD0D", "requires": { "bins": ["websearch"] } } }
---

# websearch (OpenClaw Skill)

Search the internet and fetch web page content. No API key needed.

## Commands

```bash
# Text search (DuckDuckGo)
websearch "query"                          # default 5 results
websearch "query" -n 10                    # more results
websearch "query" --news                   # news search
websearch "query" --region kr-kr           # region-specific
websearch "query" --json                   # JSON output

# Fetch & read a web page (Playwright Chromium)
websearch --fetch URL                      # extract readable text
websearch --fetch URL --screenshot /tmp/shot.png
```

## When to use

| Situation | Command |
|-----------|---------|
| General web search | `websearch "query"` |
| Time-sensitive news | `websearch "query" --news` |
| User provides a URL | `websearch --fetch URL` |
| Need actual page content (view counts, article text, API responses) | `websearch --fetch URL` |

## Setup

1. Install websearch CLI: `bash install.sh` (from the [repo](https://github.com/Naturalium/websearch))
2. Copy this `SKILL.md` to your OpenClaw skills directory
3. Reference `websearch` in your agent's TOOLS.md or system prompt
