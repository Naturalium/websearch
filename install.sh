#!/usr/bin/env bash
# websearch installer
# Creates a Python venv, installs dependencies, and links the CLI.
set -euo pipefail

VENV_DIR="${WEBSEARCH_VENV:-$HOME/.local/share/websearch-venv}"
BIN_DIR="${WEBSEARCH_BIN:-$HOME/.local/bin}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "==> Creating Python venv at $VENV_DIR ..."
python3 -m venv "$VENV_DIR"

echo "==> Installing Python dependencies ..."
"$VENV_DIR/bin/pip" install --upgrade pip -q
"$VENV_DIR/bin/pip" install -r "$SCRIPT_DIR/requirements.txt" -q

echo "==> Installing Playwright Chromium ..."
"$VENV_DIR/bin/playwright" install chromium

echo "==> Installing websearch CLI to $BIN_DIR ..."
mkdir -p "$BIN_DIR"

# Create wrapper that activates venv
cat > "$BIN_DIR/websearch" <<WRAPPER
#!/usr/bin/env bash
exec "$VENV_DIR/bin/python3" "$SCRIPT_DIR/websearch" "\$@"
WRAPPER
chmod +x "$BIN_DIR/websearch"

echo ""
echo "Done! Make sure $BIN_DIR is in your PATH:"
echo "  export PATH=\"$BIN_DIR:\$PATH\""
echo ""
echo "Usage:"
echo "  websearch \"python tutorial\"              # text search"
echo "  websearch --fetch https://example.com    # read a web page"
