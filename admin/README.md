# Studio Journal editor (`/admin`)

`https://thefifthwall.pk/admin` runs [Sveltia CMS](https://sveltiacms.app/en/docs), which saves articles straight to `content/blog/` on the `main` branch.

## Signing in

Sign in with a GitHub access token. GitHub does not support one-click sign-in from a static page without a separate login server, so this site does not have one.

1. On GitHub, open **Settings → Developer settings → Personal access tokens → Fine-grained tokens → Generate new token**.
2. Under **Repository access**, choose **Only select repositories** and pick `thefifthwall`.
3. Under **Permissions**, set **Contents** and **Pull requests** to **Read and write**.
4. Copy the token, open `/admin`, choose **Sign In Using Access Token** and paste it.

The token stays in that browser. Treat it like a password: never commit it or send it to anyone.

## What happens when you publish

Publishing saves a Markdown file to `main`, and Vercel redeploys the site. During that deploy, `scripts/build-journal.mjs` creates the article's page at `/journal/<slug>`, adds it to `sitemap.xml` and links it from `/blog`. Nothing has to be run by hand.

An article with no title or date, or with the same web address as another article, is skipped. The reason appears in the Vercel build log.

## Previewing locally

```bash
node scripts/build-journal.mjs
npx serve .
```
