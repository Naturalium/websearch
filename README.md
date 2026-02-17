# websearch

Free CLI tool for web search and page reading. **No API key required.**

- **Search** via DuckDuckGo API (text, news)
- **Fetch** any web page via headless Chromium (Playwright) - renders JavaScript, strips clutter, returns clean text

## Install

```bash
git clone https://github.com/Naturalium/websearch.git
cd websearch
bash install.sh
```

The installer will:
1. Create a Python virtual environment (`~/.local/share/websearch-venv/`)
2. Install Python dependencies (`ddgs`, `playwright`)
3. Download Chromium for Playwright
4. Place the `websearch` command in `~/.local/bin/`

> After install, the cloned directory can be safely removed. The CLI is self-contained.

### Uninstall

```bash
bash install.sh --uninstall
```

### Prerequisites

- **Python 3.10+**
- **Linux / macOS / WSL**
- Playwright may need system libraries for Chromium. The installer tries `playwright install --with-deps chromium` first. If that fails (no sudo), run `playwright install chromium` and install missing libs manually.

## Usage

### Search

```bash
websearch "python tutorial"                # text search (default 5 results)
websearch "python tutorial" -n 10          # more results
websearch "latest AI news" --news          # news search
websearch "topic" --region kr-kr           # region-specific
websearch "topic" --json                   # JSON output
```

### Fetch page content

```bash
websearch --fetch https://example.com                        # readable text
websearch --fetch https://example.com --screenshot /tmp/s.png # + screenshot
```

Launches headless Chromium, waits for JS rendering, removes nav/ads/scripts, and returns the page text. Useful for JS-heavy sites (YouTube, SPAs, etc.).

## Options

| Flag | Description |
|------|-------------|
| `"query"` | Search query (positional) |
| `-n`, `--max-results` | Number of results (default: 5) |
| `--news` | News search |
| `--region CODE` | Region (`wt-wt`, `kr-kr`, `us-en`, `jp-jp`, ...) |
| `--json` | Raw JSON output |
| `--fetch URL` | Fetch & extract text from URL |
| `--screenshot PATH` | Save screenshot (with `--fetch`) |

## AI Agent Integration

websearch works well as a tool for AI agents (LLM tool-calling).

An example [OpenClaw](https://openclaw.io) skill definition is included in [`SKILL.md`](SKILL.md).

For other agent frameworks, call `websearch` as a subprocess and parse stdout.

## How it works

```
websearch "query"       -->  DuckDuckGo API (ddgs library)  -->  formatted results
websearch --fetch URL   -->  Playwright Chromium (headless)  -->  cleaned page text
```

No scraping of search engine HTML. DuckDuckGo provides a free API via the `ddgs` Python package. Page fetching uses a real browser engine so JavaScript-rendered content is captured correctly.

## License

MIT
