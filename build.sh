#!/usr/bin/env bash
# Build script for Cloudflare Pages.
# Production (main) uses base_url from config.toml; preview branches use
# their own *.pages.dev URL so links work on preview deployments.
set -euo pipefail

if [ "${CF_PAGES_BRANCH:-main}" = "main" ] || [ -z "${CF_PAGES_URL:-}" ]; then
  zola build
else
  zola build --base-url "$CF_PAGES_URL"
fi
