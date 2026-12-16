#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PLUGIN_SRC="$REPO_ROOT/kindlepet.koplugin"
INSTALL_DIR="$REPO_ROOT/.local-koreader"
APPRUN="$INSTALL_DIR/squashfs-root/AppRun"
PLUGINS_DIR="${HOME}/.config/koreader/plugins"
PLUGIN_DEST="$PLUGINS_DIR/kindlepet.koplugin"

if [ ! -d "$PLUGIN_SRC" ]; then
    echo "A pasta do plugin não foi encontrada em $PLUGIN_SRC." >&2
    exit 1
fi

mkdir -p "$PLUGINS_DIR"
if [ -L "$PLUGIN_DEST" ]; then
    rm -f "$PLUGIN_DEST"
elif [ -e "$PLUGIN_DEST" ]; then
    echo "Já existe uma cópia do plugin em $PLUGIN_DEST. Mova essa pasta para outro local antes de criar o link simbólico." >&2
    exit 1
fi
ln -s "$PLUGIN_SRC" "$PLUGIN_DEST"
echo "Link simbólico do plugin criado em $PLUGIN_DEST -> $PLUGIN_SRC"

if [ ! -x "$APPRUN" ]; then
    mkdir -p "$INSTALL_DIR"
    echo "Buscando a versão oficial mais recente do KOReader para Linux x86_64..."
    RELEASE_JSON="$(curl -fsSL https://api.github.com/repos/koreader/koreader/releases/latest)"
    APPIMAGE_URL="$(printf '%s' "$RELEASE_JSON" | python3 -c '
import json, sys
data = json.load(sys.stdin)
for a in data.get("assets", []):
    name = a.get("name", "")
    if name.endswith(".AppImage") and "x86_64" in name:
        print(a["browser_download_url"])
        break
')"
    if [ -z "$APPIMAGE_URL" ]; then
        echo "O pacote AppImage para x86_64 não foi encontrado na versão mais recente do KOReader." >&2
        exit 1
    fi

    APPIMAGE_PATH="$INSTALL_DIR/koreader.AppImage"
    echo "Baixando $APPIMAGE_URL"
    curl -fL "$APPIMAGE_URL" -o "$APPIMAGE_PATH"
    chmod +x "$APPIMAGE_PATH"

    echo "Extraindo o AppImage sem precisar da libfuse2..."
    (cd "$INSTALL_DIR" && rm -rf squashfs-root && ./koreader.AppImage --appimage-extract >/dev/null)
    rm -f "$APPIMAGE_PATH"
fi

# Ajusta a janela do Kindle de 11ª geração (1072 × 1448, 300 dpi) ao monitor atual.
read -r AUTO_W AUTO_H AUTO_DPI AUTO_X AUTO_Y < <(python3 -c '
sw, sh = 1440, 960
try:
    import tkinter as tk
    r = tk.Tk()
    sw, sh = r.winfo_screenwidth(), r.winfo_screenheight()
    r.destroy()
except Exception:
    pass
h = min(1448, max(560, int(sh * 0.81)))
w = round(h * 1072 / 1448)
dpi = max(120, round(300 * h / 1448))
x = max(20, (sw - w) // 2)
y = max(40, (sh - h) // 2)
print(w, h, dpi, x, y)
')

export EMULATE_READER_W="${EMULATE_READER_W:-$AUTO_W}"
export EMULATE_READER_H="${EMULATE_READER_H:-$AUTO_H}"
export EMULATE_READER_DPI="${EMULATE_READER_DPI:-$AUTO_DPI}"
export KOREADER_WINDOW_POS_X="${KOREADER_WINDOW_POS_X:-$AUTO_X}"
export KOREADER_WINDOW_POS_Y="${KOREADER_WINDOW_POS_Y:-$AUTO_Y}"

echo "Abrindo o KOReader com o KindlePet nas proporções do Kindle de 6 polegadas (${EMULATE_READER_W} × ${EMULATE_READER_H} a ${EMULATE_READER_DPI} dpi)..."
exec "$APPRUN" "$@"
