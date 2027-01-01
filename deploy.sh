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
# Use a writable cache outside the uploaded site. Without this, Wrangler searches
# parent directories for node_modules, which may not be writable.
WRANGLER_CACHE_DIR="$build/wrangler-cache" npx --yes wrangler@4 pages deploy site --project-name=meritometrics --branch=main --commit-dirty=true

# Tell IndexNow the public URLs changed. The key file is served from the site root.
indexnow_key=3257caf06a999c2af0c522a7c6e95911
if command -v curl >/dev/null 2>&1; then
  curl_exit=0
  indexnow_status=$(curl -fsS -o "$build/indexnow-response" -w '%{http_code}' \
    -X POST "https://api.indexnow.org/indexnow" \
    -H "Content-Type: application/json; charset=utf-8" \
    --data "{\"host\":\"meritometrics.com\",\"key\":\"${indexnow_key}\",\"keyLocation\":\"https://meritometrics.com/${indexnow_key}.txt\",\"urlList\":[\"https://meritometrics.com/\",\"https://meritometrics.com/privacy\",\"https://meritometrics.com/terms\"]}") || curl_exit=$?
  if [ -s "$build/indexnow-response" ]; then
    cat "$build/indexnow-response"
  fi
  echo "IndexNow HTTP status: ${indexnow_status:-000}"
  case "$indexnow_status" in
    2??) indexnow_ok=true ;;
    *) indexnow_ok=false ;;
  esac
  if [ "$curl_exit" -eq 0 ] && [ "$indexnow_ok" = true ]; then
    echo "IndexNow accepted the URL list."
  else
    echo "IndexNow notification failed; the site deploy already succeeded." >&2
  fi
else
  echo "curl not found; skipped IndexNow notification." >&2
fi
