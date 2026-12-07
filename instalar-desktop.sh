#!/usr/bin/env bash
# Instalador do DiogOffice Desktop (Linux — KDE/GNOME e outros).
# Copia o app para ~/DiogOffice e cria o ícone na Área de Trabalho e no menu de aplicativos.
set -e

SRC="$(cd "$(dirname "$0")" && pwd)"
DEST="$HOME/DiogOffice"
mkdir -p "$DEST" "$HOME/.local/share/applications" "$HOME/.local/share/diogoffice"

for f in index.html manifest.webmanifest service-worker.js icon-512.png icon-192.png icon-180.png diogoffice-desktop.sh instalar-desktop.sh LICENSE README.md; do
  if [ -f "$SRC/$f" ]; then
    cp "$SRC/$f" "$DEST/$f"
  fi
done
chmod +x "$DEST/diogoffice-desktop.sh" "$DEST/instalar-desktop.sh" 2>/dev/null || true

DESKTOP_DIR="$(xdg-user-dir DESKTOP 2>/dev/null)"
[ -n "$DESKTOP_DIR" ] || DESKTOP_DIR="$HOME/Desktop"
mkdir -p "$DESKTOP_DIR"

criar_desktop() {
  local destino="$1"
  cat > "$destino" <<EOF
[Desktop Entry]
Type=Application
Version=1.0
Name=DiogOffice
GenericName=Suíte de Escritório
Comment=Editor de textos, planilhas e apresentações — grátis
Exec=$DEST/diogoffice-desktop.sh
Icon=$DEST/icon-512.png
Terminal=false
Categories=Office;
StartupNotify=true
EOF
  chmod +x "$destino"
}

criar_desktop "$HOME/.local/share/applications/diogoffice.desktop"
criar_desktop "$DESKTOP_DIR/DiogOffice.desktop"

if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true
fi
if command -v gio >/dev/null 2>&1; then
  gio set "$DESKTOP_DIR/DiogOffice.desktop" metadata::trusted true 2>/dev/null || true
fi

echo "✅ DiogOffice instalado em: $DEST"
echo "   Ícone criado na Área de Trabalho e no menu de aplicativos."
echo "   Para abrir: clique no ícone DiogOffice (ou rode: $DEST/diogoffice-desktop.sh)"
echo "   Funciona offline — nenhum download é necessário depois de instalado."
