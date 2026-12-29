# meritometrics.com

The static site at https://meritometrics.com. It is hosted on Cloudflare Pages, project
`meritometrics`, by direct upload: pushing to `main` does not publish.

## Publish

From a clean checkout of `main`, with `CLOUDFLARE_API_TOKEN` (Cloudflare Pages: Edit) and
`CLOUDFLARE_ACCOUNT_ID` in the environment:

```bash
rm -rf /tmp/meritometrics-site && mkdir /tmp/meritometrics-site
git archive main | tar -x -C /tmp/meritometrics-site
rm /tmp/meritometrics-site/README.md
npx wrangler pages deploy /tmp/meritometrics-site --project-name=meritometrics --branch=main
```

## Domain

DNS for meritometrics.com is on Cloudflare. The bare domain and `www` are custom domains of the
Pages project. Pages serves `terms.html` and `privacy.html` at `/terms` and `/privacy`, and
redirects the `.html` addresses there.
