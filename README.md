# websearch

Free web search and page reader CLI. No API key required.

Uses **DuckDuckGo** for search and **Playwright Chromium** for reading web pages.

## Install

```bash
git clone https://github.com/ShimJaeYeong/websearch.git
cd websearch
bash install.sh
```

This creates a Python venv, installs dependencies (ddgs, playwright), and puts the `websearch` command in `~/.local/bin/`.

## Usage

### Search (DuckDuckGo)

```bash
websearch "python tutorial"                    # text search (default 5 results)
websearch "python tutorial" -n 10              # more results
websearch "latest AI news" --news              # news search
websearch "topic" --region kr-kr               # region-specific (Korean)
websearch "topic" --json                       # raw JSON output
```

### Fetch page content (Playwright Chromium)

```bash
websearch --fetch https://example.com                    # extract readable text
websearch --fetch https://example.com --screenshot /tmp/s.png  # + screenshot
```

The `--fetch` mode launches a headless Chromium browser, renders the page (including JavaScript), strips navigation/ads/scripts, and returns clean readable text.

## Options

| Flag | Description |
|------|-------------|
| `"query"` | Search query |
| `-n`, `--max-results` | Max search results (default: 5) |
| `--news` | News search mode |
| `--region` | Region code (`kr-kr`, `us-en`, `jp-jp`, `wt-wt`) |
| `--json` | Output raw JSON |
| `--fetch URL` | Fetch & extract text from a URL |
| `--screenshot PATH` | Save full-page screenshot (use with `--fetch`) |

## OpenClaw Integration

An [OpenClaw](https://github.com/nicepkg/openclaw) skill definition is included in `SKILL.md`. Copy it to your OpenClaw skills directory to use websearch as an agent skill.

## Requirements

- Python 3.10+
- Works on Linux, macOS, WSL

## License

MIT
