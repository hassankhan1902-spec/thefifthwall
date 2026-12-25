# The Fifth Wall — Architecture & Luxury Interior Studio

Official static website for **The Fifth Wall**, an architecture and luxury interior design studio headquartered in Islamabad, serving clients nationwide across Pakistan.

## Project Structure

```text
.
├── index.html                 # Studio homepage (hero, about, services, portfolio, estimator, process, reviews, FAQ, contact)
├── services.html              # Detailed service disciplines and engagement model comparison
├── cost-estimator.html        # Interactive turnkey construction & interior cost estimator
├── blog.html                  # Studio Journal & architectural monographs
├── favicon.ico                # Root site favicon
├── vercel.json                # Vercel deployment & /admin SPA rewrite config
├── netlify.toml               # Netlify publish & /admin SPA redirect config
├── admin/                     # Decap CMS dashboard (config.yml, index.html, README.md)
├── api/                       # Vercel serverless functions for GitHub OAuth / PKCE
├── content/
│   └── blog/                  # Markdown articles + index.json manifest for blog.html
├── images/
│   ├── brand/                 # Studio logos & emblems
│   ├── favicons/              # Favicon assets (SVG, PNG, ICO)
│   ├── projects/              # Portfolio photography grouped by project
│   │   ├── house-923/
│   │   ├── mehak-salon/
│   │   ├── office-g9/
│   │   └── osama-house/
│   ├── vibes/                 # Cost estimator architectural style moodboards
│   ├── blog/                  # Blog article cover images
│   └── uploads/               # Media uploaded through Decap CMS
├── resources/                 # Brand reference assets (brand kit, source logo)
└── archive/                   # Safely archived backups, legacy HTML, and unused images
    ├── backups/
    ├── legacy/
    └── unused-images/
```

## Local Preview

Because the blog fetches Markdown files from `content/blog/`, serve the root directory over HTTP instead of opening HTML files directly with `file://`:

```bash
npx serve .
```

To test **Decap CMS** locally, see [admin/README.md](admin/README.md).
