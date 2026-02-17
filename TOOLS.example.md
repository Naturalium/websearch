## Web Search (websearch CLI)

**IMPORTANT**: Use the `websearch` CLI command via the `exec` tool for ALL internet tasks.
It uses DuckDuckGo (no API key) + Playwright Chromium headless browser.

### Search the web
```bash
websearch "search query"                     # text search (5 results)
websearch "query" -n 10                      # more results
websearch "topic" --news                     # news search
websearch "query" --news --region kr-kr      # region-specific news
websearch "query" --json                     # JSON output
```

### Read/Fetch a specific URL
**When a user provides a URL, ALWAYS use `--fetch`:**
```bash
websearch --fetch "https://example.com"                          # extract text
websearch --fetch "https://www.youtube.com/watch?v=VIDEO_ID"     # read YouTube page
websearch --fetch "https://page.com" --screenshot /tmp/page.png  # + screenshot
```

### Typical workflow
1. **User asks a question** → `websearch "topic"`
2. **User gives a URL** → `websearch --fetch "URL"`
3. **Need details from search result** → `websearch --fetch "result-url"`
