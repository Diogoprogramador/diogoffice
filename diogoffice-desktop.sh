#!/usr/bin/env bash
# DiogOffice Desktop — abre o app numa janela própria do navegador (modo app),
# servindo os arquivos desta pasta num servidor local (porta 8765).
# Funciona offline: nenhum arquivo vem da internet.
APP_DIR="$(cd "$(dirname "$0")" && pwd)"
PORT=8765
URL="http://localhost:$PORT"
LOG_DIR="$HOME/.local/share/diogoffice"
PROFILE="$HOME/.local/share/diogoffice-browser"
mkdir -p "$LOG_DIR" "$PROFILE"

port_open() { (exec 3<>"/dev/tcp/127.0.0.1/$PORT") 2>/dev/null; }

if ! port_open; then
  nohup python3 -m http.server "$PORT" --directory "$APP_DIR" >"$LOG_DIR/server.log" 2>&1 &
  for _ in $(seq 1 25); do
    port_open && break
    sleep 0.2
  done
fi

for browser in brave brave-browser google-chrome google-chrome-stable chromium chromium-browser microsoft-edge; do
  if command -v "$browser" >/dev/null 2>&1; then
    exec "$browser" --app="$URL" --user-data-dir="$PROFILE" --no-first-run
  fi
done

if command -v firefox >/dev/null 2>&1; then
  exec firefox --new-window "$URL"
fi

exec xdg-open "$URL"
