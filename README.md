# meritometrics.com

The static site at https://meritometrics.com. It is hosted on Cloudflare Pages, project
`meritometrics`, by direct upload: pushing to `main` does not publish.

## Publish

With `CLOUDFLARE_API_TOKEN` (Cloudflare Pages: Edit) and `CLOUDFLARE_ACCOUNT_ID` in the environment:

```bash
./deploy.sh
```

It uploads what is committed on `main`, not the working files.

## Styles and icons

The home page and the 404 page share `tailwind.css`, which contains only the Tailwind classes those
pages use. After changing classes in `index.html` or `404.html`, rebuild it with the
[Tailwind CSS standalone binary](https://github.com/tailwindlabs/tailwindcss/releases/tag/v3.4.17)
for your platform and commit the result:

```bash
tailwindcss --content './index.html,./404.html' -o tailwind.css --minify
```

Use version 3.4.17. No Node toolchain is needed for this build. The generated stylesheet is linked
last in each page's head so that Tailwind utilities take precedence over the icon styles.
`deploy.sh` uploads the committed stylesheet.

`icons.css` and `webfonts/` contain a subset of Font Awesome Free 6.6.0 with the five icons used by
the site. To add an icon, add its rule to `icons.css` and regenerate the corresponding WOFF2 font.

## Domain

DNS for meritometrics.com is on Cloudflare. The bare domain and `www` are custom domains of the
Pages project, and [functions/_middleware.js](functions/_middleware.js) redirects `www` to the bare
domain. The same middleware sends `X-Robots-Tag: noindex` when the host ends in `.pages.dev`.
Pages serves `terms.html` and `privacy.html` at `/terms` and `/privacy`, and redirects the
`.html` addresses there.

After a successful upload, `deploy.sh` posts `https://meritometrics.com/`, `/privacy`, and `/terms`
to IndexNow. The key file is `/3257caf06a999c2af0c522a7c6e95911.txt`.
