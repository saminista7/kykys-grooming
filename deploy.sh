#!/usr/bin/env bash
# Deploy to Vercel with the client's real photos in place of the stand-ins in img/.
# The photos are kept outside this repo. Point PHOTOS_DIR at them (default: ../kykys-grooming-photos).
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
photos="${PHOTOS_DIR:-$here/../kykys-grooming-photos}"

if ! ls "$photos"/*.jpg >/dev/null 2>&1; then
  echo "No photos found in $photos. Set PHOTOS_DIR to the folder holding the real img/*.jpg files." >&2
  exit 1
fi

build="$(mktemp -d)"
trap 'cd "$here"; rm -rf "$build"' EXIT

cp -r "$here/index.html" "$here/favicon.svg" "$here/img" "$here/.vercel" "$build/"
cp "$photos"/*.jpg "$build/img/"

cd "$build"
vercel --prod
