#!/usr/bin/env bash
# Build and deploy the site to Cloudflare Workers from this machine.
# First run: `npx wrangler login` (opens a browser to sign in to Cloudflare).
set -euo pipefail
cd "$(dirname "$0")"

npx wrangler deploy   # runs build.sh first (see [build] in wrangler.toml)
