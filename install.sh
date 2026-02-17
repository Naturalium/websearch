#!/usr/bin/env bash
# websearch installer / uninstaller
set -euo pipefail

VENV_DIR="${WEBSEARCH_VENV:-$HOME/.local/share/websearch-venv}"
BIN_DIR="${WEBSEARCH_BIN:-$HOME/.local/bin}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

usage() {
    echo "Usage: bash install.sh [--uninstall]"
    echo ""
    echo "  install (default)   Install websearch CLI"
    echo "  --uninstall         Remove websearch CLI and venv"
}

do_install() {
    echo "==> Creating Python venv at $VENV_DIR ..."
    python3 -m venv "$VENV_DIR"

    echo "==> Installing Python dependencies ..."
    "$VENV_DIR/bin/pip" install --upgrade pip -q
    "$VENV_DIR/bin/pip" install -r "$SCRIPT_DIR/requirements.txt" -q

    echo "==> Installing Playwright Chromium (this may take a minute) ..."
    "$VENV_DIR/bin/playwright" install --with-deps chromium 2>/dev/null \
        || "$VENV_DIR/bin/playwright" install chromium

    echo "==> Installing websearch to $BIN_DIR ..."
    mkdir -p "$BIN_DIR"
    # Copy script with venv shebang so it works independently of the clone dir
    {
        echo "#!$VENV_DIR/bin/python3"
        tail -n +2 "$SCRIPT_DIR/websearch"
    } > "$BIN_DIR/websearch"
    chmod +x "$BIN_DIR/websearch"

    echo ""
    echo "Installed successfully!"
    if [[ ":$PATH:" != *":$BIN_DIR:"* ]]; then
        echo ""
        echo "Add this to your shell profile (~/.bashrc or ~/.zshrc):"
        echo "  export PATH=\"$BIN_DIR:\$PATH\""
    fi
    echo ""
    echo "Quick test:"
    echo "  websearch \"hello world\""
    echo "  websearch --fetch https://example.com"
}

do_uninstall() {
    echo "==> Removing websearch CLI ..."
    rm -f "$BIN_DIR/websearch"
    echo "==> Removing venv at $VENV_DIR ..."
    rm -rf "$VENV_DIR"
    echo "Done. websearch has been removed."
}

case "${1:-}" in
    --uninstall) do_uninstall ;;
    --help|-h)   usage ;;
    "")          do_install ;;
    *)           echo "Unknown option: $1"; usage; exit 1 ;;
esac
