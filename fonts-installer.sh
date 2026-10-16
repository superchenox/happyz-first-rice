#!/usr/bin/env bash
set -euo pipefail

DEST="usr/local/share/fonts/Personal"
TMP="$(mktemp -d)"

trap 'rm -rf "$TMP"' EXIT

mkdir -p "$DEST"/{SpaceGrotesk,Datatype,ShareTechMono,NerdSymbols,IosevkaTerm,Sono}

download() {
    curl -fL --retry 3 "$1" -o "$2"
}

echo "Baixando Space Grotesk..."
download \
  'https://raw.githubusercontent.com/google/fonts/main/ofl/spacegrotesk/SpaceGrotesk%5Bwght%5D.ttf' \
  "$DEST/SpaceGrotesk/SpaceGrotesk.ttf"

echo "Baixando Datatype..."
download \
  'https://raw.githubusercontent.com/google/fonts/main/ofl/datatype/Datatype%5Bwdth%2Cwght%5D.ttf' \
  "$DEST/Datatype/Datatype.ttf"

echo "Baixando Share Tech Mono..."
download \
  'https://raw.githubusercontent.com/google/fonts/main/ofl/sharetechmono/ShareTechMono-Regular.ttf' \
  "$DEST/ShareTechMono/ShareTechMono.ttf"

echo "Baixando Nerd Fonts Symbols Only..."
download \
  'https://github.com/ryanoasis/nerd-fonts/releases/latest/download/NerdFontsSymbolsOnly.tar.xz' \
  "$TMP/symbols.tar.xz"

tar -xJf "$TMP/symbols.tar.xz" -C "$DEST/NerdSymbols"

echo "Baixando Iosevka Term..."
git clone --depth 1 \
  https://github.com/iosevka-webfonts/iosevka-term.git \
  "$TMP/iosevka-term"

find "$TMP/iosevka-term/ttf" -type f -iname '*.ttf' \
  -exec cp -n -t "$DEST/IosevkaTerm" {} +

echo "Baixando Sono..."
git clone --depth 1 \
  https://github.com/sursly/sono.git \
  "$TMP/sono"

find "$TMP/sono/fonts" -type f \
  \( -iname '*.ttf' -o -iname '*.otf' \) \
  -exec cp -n -t "$DEST/Sono" {} +

fc-cache -f

echo "Pronto! Fontes instaladas em:"
echo "$DEST"
