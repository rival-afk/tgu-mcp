#!/bin/sh
#curl -fsSL https://raw.githubusercontent.com/rival-afk/tgu-mcp/main/install.sh | sh
set -eu
REPO="git+https://github.com/rival-afk/tgu-mcp.git"

if command -v pipx >/dev/null 2>&1; then
  echo "→ pipx install --force tgu-mcp"
  pipx install --force "$REPO"
else
  PY="${PYTHON:-python3}"
  if ! command -v "$PY" >/dev/null 2>&1; then
    echo "ошибка: python3 не найден" >&2
    exit 1
  fi
  echo "→ $PY -m pip install --user --upgrade tgu-mcp"
  "$PY" -m pip install --user --upgrade --no-cache-dir "$REPO"
fi

echo "✓ tgu-mcp установлен"
if command -v tgu-mcp >/dev/null 2>&1; then
  echo "  команда: tgu-mcp"
else
  echo "  если 'tgu-mcp' не найден, добавь в PATH: $(python3 -m site --user-base 2>/dev/null)/bin"
fi

if command -v opencode >/dev/null 2>&1; then
  echo "→ подключаю к OpenCode (глобально):"
  opencode mcp add tgu --global -- tgu-mcp || true
  echo "  перезапусти OpenCode (или открой новый чат), чтобы подключить MCP"
else
  echo "→ подключи в своём MCP-клиенте: tgu-mcp (stdio)"
fi
