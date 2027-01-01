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
domain. The same middleware sends `X-Robots-Tag: noindex` when the host ends in `.pages.dev`.
Pages serves `terms.html` and `privacy.html` at `/terms` and `/privacy`, and redirects the
`.html` addresses there.

After a successful upload, `deploy.sh` posts `https://meritometrics.com/`, `/privacy`, and `/terms`
to IndexNow. The key file is `/3257caf06a999c2af0c522a7c6e95911.txt`.
