#!/bin/sh
# Rebuild the downloadable archive from the bind-mounted reader on every start,
# so /download.zip always matches the current file.
set -e

SRC=/usr/share/nginx/html/GodUpload-Article-Reader.html
OUT=/usr/share/nginx/html/GodUpload-Article-Reader.zip

rm -f "$OUT"
zip -j -X -q "$OUT" "$SRC"
