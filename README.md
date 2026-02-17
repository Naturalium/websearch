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

## OpenClaw Integration

[OpenClaw](https://openclaw.io) is a self-hosted AI agent platform. websearch gives your OpenClaw agent free, unlimited web access without any API key (no Brave, Perplexity, or Grok subscription needed).

### 1. Install the skill

```bash
# Find your OpenClaw skills directory
SKILLS_DIR=$(dirname "$(which openclaw 2>/dev/null || echo "$HOME/.npm-global/lib/node_modules/openclaw")")/lib/node_modules/openclaw/skills

# Copy the skill
mkdir -p "$SKILLS_DIR/websearch"
cp SKILL.md "$SKILLS_DIR/websearch/SKILL.md"
```

Verify:
```bash
npx openclaw skills list
# websearch should appear as "ready"
```

### 2. Disable the built-in web_search (optional)

OpenClaw's built-in `web_search` requires a paid API (Brave/Perplexity/Grok). Since websearch replaces it for free, you can disable it:

```bash
npx openclaw config set tools.web.search.enabled false
```

### 3. Add to your TOOLS.md

Create or edit `TOOLS.md` in your OpenClaw workspace directory. This tells the agent how and when to use websearch.

Copy the contents of [`TOOLS.example.md`](TOOLS.example.md) into your `TOOLS.md`:

```bash
cat TOOLS.example.md >> /path/to/your/workspace/TOOLS.md
```

### 4. Restart and test

```bash
# Restart the gateway
systemctl --user restart openclaw-gateway

# Or if running manually
npx openclaw gateway
```

Ask your agent something like "오늘 비트코인 시세 알려줘" or "what's trending on GitHub today" - it will use websearch automatically.

### How it works with OpenClaw

```
User message → OpenClaw Agent → exec tool → websearch CLI → DuckDuckGo / Playwright
                                                ↓
                                         stdout (text results)
                                                ↓
                                    Agent reads and responds
```

The agent calls `websearch` via the `exec` tool, reads the stdout output, and uses it to answer. No special tool registration needed - it works through the standard shell command interface.

## Other Agent Frameworks

websearch is a simple CLI that reads from arguments and writes to stdout, so it works with any agent framework that supports shell commands:

```python
import subprocess
result = subprocess.run(["websearch", "query"], capture_output=True, text=True)
print(result.stdout)
```

## How it works

```
websearch "query"       -->  DuckDuckGo API (ddgs library)  -->  formatted results
websearch --fetch URL   -->  Playwright Chromium (headless)  -->  cleaned page text
```

No scraping of search engine HTML. DuckDuckGo provides a free API via the `ddgs` Python package. Page fetching uses a real browser engine so JavaScript-rendered content is captured correctly.

## License

MIT
