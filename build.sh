#!/bin/sh
# Vercel build: copy the site into public/ and join split media files (name.ext.partNN -> name.ext)
set -e
rm -rf public && mkdir public
for f in *; do
  case "$f" in public|build.sh|vercel.json|*.part[0-9][0-9]) ;; *) cp -r "$f" public/ ;; esac
done
for p in *.part00; do
  [ -e "$p" ] || continue
  base="${p%.part00}"
  cat "$base".part[0-9][0-9] > "public/$base"
done
ls -la public | head -80
