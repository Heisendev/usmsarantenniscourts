#!/usr/bin/env bash
# Downloads the court renders into ./images so the site can be deployed
# with the images bundled (the source links are time-limited — run this soon).
#
# Usage:  bash download-images.sh
# Needs:  curl  (preinstalled on macOS/Linux; on Windows use Git Bash)

set -euo pipefail
cd "$(dirname "$0")"
mkdir -p images

PS="https://photoshop-api.adobe.io/v2/short-url/urn:aaid:ps:US:"

declare -a MAP=(
  "original.jpg|https://at.adobe.com/Gj7oWu8DACEtXd0E"
  "01.png|${PS}fd0c4760-9faf-457c-aa34-912b29712262"
  "02.png|${PS}ede3f446-4fbd-42b6-9cb1-83832ad6e2c5"
  "03.png|${PS}6c15f69c-6cfb-466d-9da1-841af537283e"
  "04.png|${PS}619c47c1-72c9-4cd5-99b6-5ce9970507a7"
  "05.png|${PS}6a9a16f6-428d-4b68-9e36-a757325a4de8"
  "06.png|${PS}0d0aa66d-533d-4bd9-9cc3-af58a41a8749"
  "07.png|${PS}c519697c-2770-4e87-8b5c-aa7eeb9b1442"
  "08.png|${PS}be758bd2-004f-4198-8195-549026d846c1"
  "09.png|${PS}1241de0e-f823-4b02-875c-521d5c3b90fb"
  "10.png|${PS}34e29f0a-c1bd-455c-b07b-6eea9e432191"
  "11.png|${PS}992452da-ca86-4a48-9abd-99446d6c8ac7"
)

fail=0
for entry in "${MAP[@]}"; do
  name="${entry%%|*}"
  url="${entry#*|}"
  printf 'Fetching %-14s ' "$name"
  if curl -fsSL "$url" -o "images/$name"; then
    echo "ok"
  else
    echo "FAILED (link may have expired)"
    fail=1
  fi
done

if [ "$fail" -ne 0 ]; then
  echo
  echo "One or more links failed — they are short-lived. Ask Claude to regenerate the renders,"
  echo "then update the URLs in this script and re-run."
  exit 1
fi
echo
echo "Done. All renders are in ./images — you can now deploy."
