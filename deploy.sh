#!/bin/sh
# Publishes the committed main branch to Cloudflare Pages (project meritometrics).
# Needs CLOUDFLARE_API_TOKEN (Cloudflare Pages: Edit) and CLOUDFLARE_ACCOUNT_ID in the environment.
set -eu
cd "$(dirname "$0")"
build=$(mktemp -d)
trap 'rm -rf "$build"' EXIT
mkdir "$build/site"
git archive main | tar -x -C "$build/site"
# The redirect code runs on Cloudflare and is not a page; the rest is not for visitors.
mv "$build/site/functions" "$build/functions"
rm "$build/site/README.md" "$build/site/deploy.sh"
cd "$build"
npx --yes wrangler@4 pages deploy site --project-name=meritometrics --branch=main --commit-dirty=true
