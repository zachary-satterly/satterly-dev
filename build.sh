#!/usr/bin/env bash
# Cloudflare Pages Direct Upload. Never delete an existing output directory.
set -euo pipefail
out=${1:-public}
mkdir -p -- "$out"
out=$(cd "$out" && pwd -P)
cd "$(dirname "$0")"

files=(index.html about.html security.html projects.html 404.html home.css pages.css
       main.js favicon.svg _headers sitemap.xml robots.txt .well-known/security.txt)

# Stage in isolation. A failed render leaves the last export usable.
temp=$(mktemp -d "${TMPDIR:-/tmp}/satterly-card.XXXXXXXX")
trap 'rm -rf -- "$temp"' EXIT
if [[ -n ${SOCIAL_PNG:-} ]]; then
  cp "$SOCIAL_PNG" "$temp/social.png"
else
  chrome=${CHROME:-}
  if [[ -z $chrome && $(uname) == Darwin ]]; then
    chrome="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
  fi
  "${chrome:-google-chrome}" --headless --disable-background-networking --no-first-run \
    --user-data-dir="$temp/chrome" --force-prefers-reduced-motion --hide-scrollbars \
    --window-size=1200,630 --force-device-scale-factor=1 \
    --screenshot="$temp/social.png" "file://$PWD/social.html"
fi
test -s "$temp/social.png"

# Refuse to include unknown files or follow symlinks from an earlier export.
shopt -s nullglob dotglob
for item in "$out"/* "$out"/.well-known/*; do
  name=${item#"$out"/}
  if [[ ! -L $item ]]; then
    if [[ $name == .well-known && -d $item ]]; then continue; fi
    if [[ -f $item ]]; then
      for known in "${files[@]}" social.png; do
        if [[ $name == "$known" ]]; then continue 2; fi
      done
    fi
  fi
  echo "Unexpected file in output directory: $name" >&2
  exit 1
done
mkdir -p "$out/.well-known"
for file in "${files[@]}"; do cp "$file" "$out/$file"; done
cp "$temp/social.png" "$out/"
