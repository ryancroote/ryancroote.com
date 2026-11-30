#!/usr/bin/env bash
# Builds the site into public/. Wrangler runs this automatically before
# `wrangler deploy` (see [build] in wrangler.toml), both on your Mac and
# in Cloudflare's Workers Builds.
set -euo pipefail
cd "$(dirname "$0")"

ZOLA_VERSION="${ZOLA_VERSION:-0.22.1}"

if command -v zola >/dev/null 2>&1; then
  ZOLA=zola
else
  # Not installed (e.g. Cloudflare's build machine): fetch the Linux binary.
  mkdir -p .bin
  if [ ! -x .bin/zola ]; then
    curl -sSfL "https://github.com/getzola/zola/releases/download/v${ZOLA_VERSION}/zola-v${ZOLA_VERSION}-x86_64-unknown-linux-gnu.tar.gz" \
      | tar -xz -C .bin
  fi
  ZOLA=./.bin/zola
fi

"$ZOLA" build
