# meritometrics.com

The static site at https://meritometrics.com. It is hosted on Cloudflare Pages, project
`meritometrics`, by direct upload: pushing to `main` does not publish.

## Publish

With `CLOUDFLARE_API_TOKEN` (Cloudflare Pages: Edit) and `CLOUDFLARE_ACCOUNT_ID` in the environment:

```bash
./deploy.sh
```

It uploads what is committed on `main`, not the working files.

## Domain

DNS for meritometrics.com is on Cloudflare. The bare domain and `www` are custom domains of the
Pages project, and [functions/_middleware.js](functions/_middleware.js) redirects `www` to the bare
domain. Pages serves `terms.html` and `privacy.html` at `/terms` and `/privacy`, and redirects the
`.html` addresses there.
