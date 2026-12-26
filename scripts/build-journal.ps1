# Generates standalone, SEO-indexable HTML pages under /journal/<slug>.html
# from every Markdown monograph listed in content/blog/index.json, and updates sitemap.xml.

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$blogDir = Join-Path $root "content\blog"
$outDir = Join-Path $root "journal"
New-Item -ItemType Directory -Path $outDir -Force | Out-Null

function Escape-Html([string]$s) {
  if ([string]::IsNullOrEmpty($s)) { return "" }
  return $s.Replace("&", "&amp;").Replace("<", "&lt;").Replace(">", "&gt;").Replace('"', "&quot;").Replace("'", "&#39;")
}

function Escape-Json([string]$s) {
  if ([string]::IsNullOrEmpty($s)) { return "" }
  return ($s -replace '\\', '\\' -replace '"', '\"' -replace "`r", '' -replace "`n", ' ')
}

function Format-InlineMd([string]$s) {
  $res = Escape-Html $s
  $res = [regex]::Replace($res, '\*\*(.+?)\*\*', '<strong>$1</strong>')
  $res = [regex]::Replace($res, '\*(.+?)\*', '<em>$1</em>')
  $res = [regex]::Replace($res, '`([^`]+)`', '<code>$1</code>')
  return $res
}

function Convert-MdToHtml([string]$md) {
  $lines = $md -split "`r?`n"
  $sb = New-Object System.Text.StringBuilder
  $inList = $false
  foreach ($raw in $lines) {
    $line = $raw.Trim()
    if ($line.StartsWith("### ")) {
      if ($inList) { [void]$sb.AppendLine("</ul>"); $inList = $false }
      [void]$sb.AppendLine("<h3>$(Format-InlineMd ($line.Substring(4)))</h3>")
    } elseif ($line.StartsWith("## ")) {
      if ($inList) { [void]$sb.AppendLine("</ul>"); $inList = $false }
      [void]$sb.AppendLine("<h2>$(Format-InlineMd ($line.Substring(3)))</h2>")
    } elseif ($line.StartsWith("# ")) {
      if ($inList) { [void]$sb.AppendLine("</ul>"); $inList = $false }
      [void]$sb.AppendLine("<h2>$(Format-InlineMd ($line.Substring(2)))</h2>")
    } elseif ($line.StartsWith("> ")) {
      if ($inList) { [void]$sb.AppendLine("</ul>"); $inList = $false }
      [void]$sb.AppendLine("<blockquote>$(Format-InlineMd ($line.Substring(2)))</blockquote>")
    } elseif ($line.StartsWith("* ") -or $line.StartsWith("- ")) {
      if (-not $inList) { [void]$sb.AppendLine("<ul>"); $inList = $true }
      [void]$sb.AppendLine("<li>$(Format-InlineMd ($line.Substring(2)))</li>")
    } elseif ($line.Length -gt 0) {
      if ($inList) { [void]$sb.AppendLine("</ul>"); $inList = $false }
      [void]$sb.AppendLine("<p>$(Format-InlineMd $line)</p>")
    }
  }
  if ($inList) { [void]$sb.AppendLine("</ul>") }
  return $sb.ToString()
}

function Parse-Frontmatter([string]$raw) {
  $meta = @{
    title = ""
    date = "2026-10-01"
    author = "The Fifth Wall Studio"
    category = "Architecture & Planning"
    excerpt = ""
    cover_image = ""
    cover_alt = ""
    read_time = ""
    meta_title = ""
    meta_description = ""
    keywords = @()
  }
  $body = $raw
  $m = [regex]::Match($raw, '(?s)^---\r?\n(.*?)\r?\n---\r?\n(.*)$')
  if ($m.Success) {
    $yaml = $m.Groups[1].Value
    $body = $m.Groups[2].Value.Trim()
    $inKeywords = $false
    foreach ($line in ($yaml -split "`r?`n")) {
      if ($line -match '^\s*keywords\s*:\s*$') {
        $inKeywords = $true
        continue
      }
      if ($inKeywords) {
        if ($line -match '^\s*-\s*(.+)$') {
          $kw = $matches[1].Trim().Trim('"').Trim("'")
          $meta.keywords += $kw
          continue
        } elseif ($line -match '^\S') {
          $inKeywords = $false
        }
      }
      if ($line -match '^\s*([a-zA-Z0-9_]+)\s*:\s*(.+)$') {
        $k = $matches[1].Trim()
        $v = $matches[2].Trim().Trim('"').Trim("'")
        if ($meta.ContainsKey($k)) {
          $meta[$k] = $v
        }
      }
    }
  }
  $meta.body = $body
  return $meta
}

function Format-HumanDate([string]$d) {
  try {
    $dt = [datetime]::ParseExact($d.Substring(0,10), "yyyy-MM-dd", $null)
    return $dt.ToString("MMMM d, yyyy")
  } catch {
    return $d
  }
}

$indexFiles = Get-Content (Join-Path $blogDir "index.json") -Raw | ConvertFrom-Json
$articles = @()

foreach ($fileName in $indexFiles) {
  $fullPath = Join-Path $blogDir $fileName
  if (-not (Test-Path $fullPath)) { continue }
  $raw = [System.IO.File]::ReadAllText($fullPath, $utf8NoBom)
  $meta = Parse-Frontmatter $raw
  $slug = ($fileName -replace '\.md$', '') -replace '^\d{4}-\d{2}-\d{2}-', ''

  $wordCount = ($meta.body -split '\s+' | Where-Object { $_ }).Count
  $readTime = if ($meta.read_time) { $meta.read_time } else { "$([math]::Max(1, [math]::Ceiling($wordCount / 180))) min read" }

  $plainExcerpt = $meta.excerpt
  if (-not $plainExcerpt) {
    $firstPara = ($meta.body -split "`r?`n" | Where-Object { $_.Trim() -and -not $_.Trim().StartsWith("#") } | Select-Object -First 2) -join " "
    $plainExcerpt = ($firstPara -replace '\*\*|\*|`', '')
    if ($plainExcerpt.Length -gt 160) { $plainExcerpt = $plainExcerpt.Substring(0, 157).TrimEnd() + "..." }
  }

  $seoTitle = if ($meta.meta_title) { $meta.meta_title } else { "$($meta.title) | The Fifth Wall" }
  $seoDesc = if ($meta.meta_description) { $meta.meta_description } else { $plainExcerpt }
  if ($seoDesc.Length -gt 160) { $seoDesc = $seoDesc.Substring(0, 157).TrimEnd() + "..." }

  $coverPath = $meta.cover_image
  if ($coverPath -and -not $coverPath.StartsWith("/")) { $coverPath = "/$coverPath" }
  $ogImage = if ($coverPath) { "https://thefifthwall.pk$coverPath" } else { "https://thefifthwall.pk/images/projects/house-923/house-923-exterior.jpg" }

  $articles += [PSCustomObject]@{
    fileName = $fileName
    slug = $slug
    url = "https://thefifthwall.pk/journal/$slug"
    relUrl = "/journal/$slug"
    title = $meta.title
    date = $meta.date
    humanDate = Format-HumanDate $meta.date
    author = $meta.author
    category = $meta.category
    excerpt = $plainExcerpt
    coverPath = $coverPath
    coverAlt = if ($meta.cover_alt) { $meta.cover_alt } else { $meta.title }
    ogImage = $ogImage
    readTime = $readTime
    seoTitle = $seoTitle
    seoDesc = $seoDesc
    keywords = if ($meta.keywords.Count -gt 0) { $meta.keywords -join ", " } else { "Islamabad architecture, Pakistan luxury homes, The Fifth Wall" }
    bodyHtml = Convert-MdToHtml $meta.body
  }
}

foreach ($art in $articles) {
  $related = $articles | Where-Object { $_.slug -ne $art.slug } | Select-Object -First 3
  $relatedCards = ($related | ForEach-Object {
    @"
          <a href="$($_.relUrl)" class="related-card">
            <span class="related-cat">$(Escape-Html $_.category)</span>
            <h3>$(Escape-Html $_.title)</h3>
            <span class="related-meta">$(Escape-Html $_.humanDate) &bull; $(Escape-Html $_.readTime)</span>
          </a>
"@
  }) -join "`n"

  $coverBlock = if ($art.coverPath) {
    @"
        <figure class="article-cover">
          <img src="$($art.coverPath)" alt="$(Escape-Html $art.coverAlt)" width="1200" height="675" fetchpriority="high">
        </figure>
"@
  } else { "" }

  $waMsg = [uri]::EscapeDataString("Hi, I just read your architectural monograph `"$($art.title)`" on thefifthwall.pk and would like to discuss a project.")

  $html = @"
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>$(Escape-Html $art.seoTitle)</title>
  <meta name="description" content="$(Escape-Html $art.seoDesc)">
  <meta name="keywords" content="$(Escape-Html $art.keywords)">
  <meta name="author" content="$(Escape-Html $art.author)">
  <meta name="robots" content="index, follow, max-image-preview:large, max-snippet:-1, max-video-preview:-1">
  <meta name="geo.region" content="PK-IS">
  <meta name="geo.placename" content="Islamabad">
  <link rel="canonical" href="$($art.url)">

  <!-- Open Graph / Twitter -->
  <meta property="og:type" content="article">
  <meta property="og:url" content="$($art.url)">
  <meta property="og:site_name" content="The Fifth Wall Architecture Studio">
  <meta property="og:title" content="$(Escape-Html $art.seoTitle)">
  <meta property="og:description" content="$(Escape-Html $art.seoDesc)">
  <meta property="og:image" content="$($art.ogImage)">
  <meta property="article:published_time" content="$($art.date)">
  <meta property="article:section" content="$(Escape-Html $art.category)">
  <meta name="twitter:card" content="summary_large_image">
  <meta name="twitter:title" content="$(Escape-Html $art.seoTitle)">
  <meta name="twitter:description" content="$(Escape-Html $art.seoDesc)">
  <meta name="twitter:image" content="$($art.ogImage)">

  <!-- Favicons -->
  <link rel="icon" type="image/svg+xml" href="/images/favicons/favicon-pakistan.svg">
  <link rel="icon" type="image/png" sizes="32x32" href="/images/favicons/favicon-pakistan-32.png">
  <link rel="apple-touch-icon" sizes="180x180" href="/images/favicons/favicon-pakistan-180.png">
  <link rel="shortcut icon" href="/favicon.ico">

  <!-- Typography -->
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,400;0,500;0,600;0,700;1,400;1,600&family=Jost:wght@300;400;500;600&display=swap" rel="stylesheet" media="print" onload="this.media='all'">
  <noscript><link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,400;0,500;0,600;0,700;1,400;1,600&family=Jost:wght@300;400;500;600&display=swap" rel="stylesheet"></noscript>

  <!-- JSON-LD Structured Data: Breadcrumbs & BlogPosting -->
  <script type="application/ld+json">
  {
    "@context": "https://schema.org",
    "@type": "BreadcrumbList",
    "itemListElement": [
      { "@type": "ListItem", "position": 1, "name": "Home", "item": "https://thefifthwall.pk/" },
      { "@type": "ListItem", "position": 2, "name": "Studio Journal", "item": "https://thefifthwall.pk/blog" },
      { "@type": "ListItem", "position": 3, "name": "$(Escape-Json $art.title)", "item": "$($art.url)" }
    ]
  }
  </script>
  <script type="application/ld+json">
  {
    "@context": "https://schema.org",
    "@type": "BlogPosting",
    "mainEntityOfPage": {
      "@type": "WebPage",
      "@id": "$($art.url)"
    },
    "headline": "$(Escape-Json $art.title)",
    "description": "$(Escape-Json $art.seoDesc)",
    "image": "$($art.ogImage)",
    "datePublished": "$($art.date)",
    "dateModified": "$($art.date)",
    "articleSection": "$(Escape-Json $art.category)",
    "inLanguage": "en-PK",
    "author": {
      "@type": "Organization",
      "name": "$(Escape-Json $art.author)",
      "url": "https://thefifthwall.pk/"
    },
    "publisher": {
      "@type": "Organization",
      "@id": "https://thefifthwall.pk/#studio",
      "name": "The Fifth Wall",
      "logo": {
        "@type": "ImageObject",
        "url": "https://thefifthwall.pk/images/brand/the-fifth-wall-logo.png"
      }
    }
  }
  </script>

  <style>
    :root {
      --bg: #FAFAF8;
      --ch: #1F1F1F;
      --ch-dark: #141414;
      --br: #8C6A3B;
      --br-light: #A6834F;
      --br-soft: rgba(140, 106, 59, 0.12);
      --sg: #555552;
      --sg-light: #8E8D88;
      --pure-wh: #FFFFFF;
      --border: #E8E6E1;
      --serif: 'Cormorant Garamond', Georgia, serif;
      --sans: 'Jost', -apple-system, BlinkMacSystemFont, sans-serif;
    }
    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
    body { background: var(--bg); color: var(--ch); font-family: var(--sans); font-weight: 300; line-height: 1.75; -webkit-font-smoothing: antialiased; }
    a { color: inherit; text-decoration: none; }
    .container { max-width: 1180px; margin: 0 auto; padding: 0 28px; }
    .site-header { position: sticky; top: 0; z-index: 100; background: rgba(250, 250, 248, 0.96); backdrop-filter: blur(10px); border-bottom: 1px solid var(--border); }
    .nav-inner { max-width: 1240px; margin: 0 auto; padding: 0 28px; height: 74px; display: flex; align-items: center; justify-content: space-between; gap: 20px; }
    .logo-img { height: 42px; width: auto; display: block; }
    .nav-menu { list-style: none; display: flex; align-items: center; gap: 22px; }
    .nav-menu a { font-size: 0.72rem; letter-spacing: 0.14em; text-transform: uppercase; font-weight: 400; color: var(--sg); transition: color 0.2s; }
    .nav-menu a:hover, .nav-menu a.active { color: var(--br); }
    .btn-cta { display: inline-flex; align-items: center; gap: 8px; padding: 11px 22px; background: var(--ch); color: #fff; font-size: 0.72rem; letter-spacing: 0.14em; text-transform: uppercase; font-weight: 500; transition: background 0.25s; }
    .btn-cta:hover { background: var(--br); }
    .btn-outline { display: inline-flex; align-items: center; gap: 8px; padding: 11px 22px; border: 1px solid var(--ch); color: var(--ch); font-size: 0.72rem; letter-spacing: 0.14em; text-transform: uppercase; font-weight: 500; transition: all 0.25s; }
    .btn-outline:hover { background: var(--ch); color: #fff; }
    .article-shell { max-width: 820px; margin: 0 auto; padding: 52px 24px 80px; }
    .breadcrumbs { display: flex; flex-wrap: wrap; align-items: center; gap: 8px; font-size: 0.76rem; color: var(--sg-light); letter-spacing: 0.06em; text-transform: uppercase; margin-bottom: 24px; }
    .breadcrumbs a:hover { color: var(--br); }
    .article-meta { display: flex; flex-wrap: wrap; align-items: center; gap: 10px; font-size: 0.78rem; color: var(--sg-light); margin-bottom: 18px; }
    .cat-pill { background: var(--br-soft); color: var(--br); padding: 4px 12px; font-size: 0.7rem; letter-spacing: 0.12em; text-transform: uppercase; font-weight: 500; }
    .article-title { font-family: var(--serif); font-size: clamp(2.1rem, 4.4vw, 3.2rem); font-weight: 500; line-height: 1.15; color: var(--ch-dark); margin-bottom: 18px; }
    .article-excerpt { font-size: 1.08rem; color: var(--sg); line-height: 1.7; margin-bottom: 28px; padding-bottom: 24px; border-bottom: 1px solid var(--border); }
    .article-cover { margin: 0 0 36px; overflow: hidden; border: 1px solid var(--border); }
    .article-cover img { width: 100%; height: auto; display: block; object-fit: cover; max-height: 460px; }
    .article-body h2 { font-family: var(--serif); font-size: 1.85rem; font-weight: 500; color: var(--ch-dark); margin: 38px 0 14px; line-height: 1.25; }
    .article-body h3 { font-family: var(--serif); font-size: 1.4rem; font-weight: 500; color: var(--ch-dark); margin: 28px 0 10px; }
    .article-body p { font-size: 1.02rem; color: #333330; margin-bottom: 18px; }
    .article-body ul { margin: 0 0 22px 22px; }
    .article-body li { font-size: 1.01rem; color: #333330; margin-bottom: 10px; }
    .article-body blockquote { border-left: 3px solid var(--br); padding: 14px 20px; margin: 26px 0; background: #F4F2ED; font-family: var(--serif); font-size: 1.25rem; font-style: italic; color: var(--ch); }
    .article-cta-box { margin-top: 48px; padding: 32px; background: var(--pure-wh); border: 1px solid var(--border); display: flex; flex-direction: column; gap: 14px; }
    .article-cta-box h2 { font-family: var(--serif); font-size: 1.7rem; font-weight: 500; color: var(--ch-dark); }
    .article-cta-box p { font-size: 0.95rem; color: var(--sg); }
    .cta-actions { display: flex; flex-wrap: wrap; gap: 12px; margin-top: 6px; }
    .related-section { border-top: 1px solid var(--border); padding: 56px 0 72px; background: #F4F3F0; }
    .related-heading { font-family: var(--serif); font-size: 1.9rem; font-weight: 500; margin-bottom: 24px; color: var(--ch-dark); }
    .related-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 22px; }
    .related-card { background: var(--pure-wh); border: 1px solid var(--border); padding: 24px; display: flex; flex-direction: column; gap: 10px; transition: border-color 0.25s, transform 0.25s; }
    .related-card:hover { border-color: var(--br); transform: translateY(-3px); }
    .related-cat { font-size: 0.68rem; letter-spacing: 0.12em; text-transform: uppercase; color: var(--br); font-weight: 500; }
    .related-card h3 { font-family: var(--serif); font-size: 1.3rem; font-weight: 500; line-height: 1.3; color: var(--ch-dark); }
    .related-meta { font-size: 0.78rem; color: var(--sg-light); margin-top: auto; }
    .site-footer { background: var(--ch-dark); color: rgba(255,255,255,0.78); padding: 52px 0 32px; }
    .footer-row { display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; gap: 20px; border-bottom: 1px solid rgba(255,255,255,0.1); padding-bottom: 28px; margin-bottom: 24px; }
    .footer-logo { height: 42px; width: auto; }
    .footer-links { display: flex; flex-wrap: wrap; gap: 20px; font-size: 0.8rem; letter-spacing: 0.08em; text-transform: uppercase; }
    .footer-links a:hover { color: var(--br-light); }
    .footer-copy { font-size: 0.78rem; color: rgba(255,255,255,0.5); display: flex; flex-wrap: wrap; justify-content: space-between; gap: 12px; }
    @media (max-width: 860px) {
      
      .related-grid { grid-template-columns: 1fr; }
    }
    @media (max-width: 960px) {
      .nav-inner { height:auto; padding:10px 20px 8px; flex-wrap:wrap; row-gap:8px; }
      .logo-img { height:36px; }
      .nav-inner > nav { order:3; width:100%; overflow-x:auto; -webkit-overflow-scrolling:touch; scrollbar-width:none; padding:2px 0 4px; }
      .nav-inner > nav::-webkit-scrollbar { display:none; }
      .nav-menu { display:flex !important; gap:6px; width:max-content; }
      .nav-menu a { font-size:0.70rem; letter-spacing:0.08em; white-space:nowrap; padding:5px 12px; background:rgba(31,31,31,0.04); border:1px solid rgba(31,31,31,0.08); border-radius:20px; color:var(--ch); display:inline-block; }
      .nav-menu a:hover, .nav-menu a.active { background:var(--ch); color:#fff; border-color:var(--ch); }
      .nav-inner > .btn, .nav-inner > .btn-cta { padding:7px 14px; font-size:0.68rem; border-radius:20px; }
    }
  </style>
</head>
<body>
  <header class="site-header">
    <div class="nav-inner">
      <a href="/" aria-label="The Fifth Wall Homepage">
        <img src="/images/brand/the-fifth-wall-logo-transparent.png" alt="The Fifth Wall Architecture Studio Logo" class="logo-img" width="400" height="224">
      </a>
      <nav aria-label="Primary Navigation">
        <ul class="nav-menu">
          <li><a href="/#about">Studio</a></li>
          <li><a href="/services">Services</a></li>
          <li><a href="/portfolio">Portfolio</a></li>
          <li><a href="/cost-estimator">Cost Estimator</a></li>
          <li><a href="/blog" class="active">Journal</a></li>
          <li><a href="/#contact">Contact</a></li>
        </ul>
      </nav>
      <a href="https://wa.me/923437761250?text=$waMsg" target="_blank" rel="noopener noreferrer" class="btn-cta">Start a Project</a>
    </div>
  </header>

  <main>
    <article class="article-shell">
      <nav class="breadcrumbs" aria-label="Breadcrumb">
        <a href="/">Home</a>
        <span>/</span>
        <a href="/blog">Studio Journal</a>
        <span>/</span>
        <span>$(Escape-Html $art.category)</span>
      </nav>

      <div class="article-meta">
        <span class="cat-pill">$(Escape-Html $art.category)</span>
        <span>&bull;</span>
        <time datetime="$($art.date)">$(Escape-Html $art.humanDate)</time>
        <span>&bull;</span>
        <span>$(Escape-Html $art.readTime)</span>
        <span>&bull;</span>
        <span>By $(Escape-Html $art.author)</span>
      </div>

      <h1 class="article-title">$(Escape-Html $art.title)</h1>
      <p class="article-excerpt">$(Escape-Html $art.excerpt)</p>

$coverBlock

      <div class="article-body">
$($art.bodyHtml)
      </div>

      <section class="article-cta-box" aria-label="Architectural Consultation">
        <h2>Planning an Architectural Build in Islamabad or Across Pakistan?</h2>
        <p>Speak directly with our principal architects for CDA/DHA permit planning, 1 Kanal &amp; 2 Kanal custom residence design, or turnkey interior execution.</p>
        <div class="cta-actions">
          <a href="https://wa.me/923437761250?text=$waMsg" target="_blank" rel="noopener noreferrer" class="btn-cta">Discuss on WhatsApp</a>
          <a href="/cost-estimator" class="btn-outline">Estimate Construction Cost</a>
          <a href="/blog" class="btn-outline">Back to Studio Journal</a>
        </div>
      </section>
    </article>

    <section class="related-section" aria-label="Related Monographs">
      <div class="container">
        <h2 class="related-heading">More from The Fifth Wall Studio Journal</h2>
        <div class="related-grid">
$relatedCards
        </div>
      </div>
    </section>
  </main>

  <footer class="site-footer">
    <div class="container">
      <div class="footer-row">
        <img src="/images/brand/the-fifth-wall-logo-white.png" alt="The Fifth Wall Architecture Studio" class="footer-logo" width="400" height="224" loading="lazy">
        <div class="footer-links">
          <a href="/">Home</a>
          <a href="/services">Services</a>
          <a href="/cost-estimator">Cost Estimator</a>
          <a href="/blog">Studio Journal</a>
          <a href="/#contact">Contact</a>
        </div>
      </div>
      <div class="footer-copy">
        <span>&copy; 2026 The Fifth Wall Architecture Studio &bull; Islamabad, Pakistan</span>
        <span>WhatsApp: +92 343 776 1250 &bull; thefifthwall.pk@gmail.com</span>
      </div>
    </div>
  </footer>
</body>
</html>
"@

  $outFile = Join-Path $outDir "$($art.slug).html"
  [System.IO.File]::WriteAllText($outFile, $html, $utf8NoBom)
  Write-Output "Generated: journal/$($art.slug).html"
}

# Update sitemap.xml with all core pages + all standalone journal articles
$today = (Get-Date).ToString("yyyy-MM-dd")
$articleSitemapEntries = ($articles | ForEach-Object {
  @"
  <url>
    <loc>$($_.url)</loc>
    <lastmod>$($_.date)</lastmod>
    <changefreq>monthly</changefreq>
    <priority>0.8</priority>
  </url>
"@
}) -join "`n"

$cityPages = @(
  "portfolio",
  "architects-islamabad",
  "architects-rawalpindi",
  "architects-lahore",
  "1-kanal-house-design-islamabad",
  "10-marla-house-design-islamabad",
  "farmhouse-architects-islamabad"
) | Where-Object { Test-Path (Join-Path $root "$_.html") }
$citySitemapEntries = ($cityPages | ForEach-Object {
  @"
  <url>
    <loc>https://thefifthwall.pk/$_</loc>
    <lastmod>$today</lastmod>
    <changefreq>monthly</changefreq>
    <priority>0.9</priority>
  </url>
"@
}) -join "`n"

$projectSitemapEntries = (Get-ChildItem (Join-Path $root "projects\*.html") -ErrorAction SilentlyContinue | ForEach-Object {
  @"
  <url>
    <loc>https://thefifthwall.pk/projects/$($_.BaseName)</loc>
    <lastmod>$today</lastmod>
    <changefreq>monthly</changefreq>
    <priority>0.85</priority>
  </url>
"@
}) -join "`n"

$sitemap = @"
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
  <url>
    <loc>https://thefifthwall.pk/</loc>
    <lastmod>$today</lastmod>
    <changefreq>weekly</changefreq>
    <priority>1.0</priority>
  </url>
  <url>
    <loc>https://thefifthwall.pk/services</loc>
    <lastmod>$today</lastmod>
    <changefreq>monthly</changefreq>
    <priority>0.9</priority>
  </url>
  <url>
    <loc>https://thefifthwall.pk/cost-estimator</loc>
    <lastmod>$today</lastmod>
    <changefreq>monthly</changefreq>
    <priority>0.9</priority>
  </url>
  <url>
    <loc>https://thefifthwall.pk/blog</loc>
    <lastmod>$today</lastmod>
    <changefreq>weekly</changefreq>
    <priority>0.8</priority>
  </url>
$citySitemapEntries
$projectSitemapEntries
$articleSitemapEntries
</urlset>
"@

[System.IO.File]::WriteAllText((Join-Path $root "sitemap.xml"), $sitemap, $utf8NoBom)
Write-Output "Updated sitemap.xml with $($articles.Count) journal article URLs."
