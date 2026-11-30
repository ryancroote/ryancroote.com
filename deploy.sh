#!/usr/bin/env bash
# Build and upload the site to Cloudflare Pages from this machine.
# First run: `npx wrangler login` (opens a browser to sign in to Cloudflare).
set -euo pipefail
cd "$(dirname "$0")"

zola build
npx wrangler pages deploy --branch main
