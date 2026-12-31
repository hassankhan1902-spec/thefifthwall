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
├── admin/                     # Journal editor, Sveltia CMS (config.yml, index.html, README.md)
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
│   └── uploads/               # Media uploaded through /admin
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

For the journal editor, see [admin/README.md](admin/README.md).
