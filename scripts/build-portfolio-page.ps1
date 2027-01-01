# Generates standalone, filterable SEO portfolio index page: /portfolio (portfolio.html)
$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)

$fontUrl = "https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,400;0,500;0,600;1,400&family=Jost:wght@300;400;500;600&display=swap"

$html = @'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Architecture &amp; Interior Design Portfolio | The Fifth Wall</title>
  <meta name="description" content="Explore completed residential villas, corporate offices &amp; commercial interiors across Islamabad, Lahore &amp; Pakistan by The Fifth Wall Architecture Studio.">
  <meta name="keywords" content="architecture portfolio islamabad, modern house designs pakistan, luxury interior design portfolio lahore islamabad, commercial interior architects pakistan, the fifth wall projects">
  <meta name="author" content="The Fifth Wall">
  <meta name="robots" content="index, follow, max-image-preview:large, max-snippet:-1, max-video-preview:-1">
  <meta name="geo.region" content="PK-IS">
  <meta name="geo.placename" content="F-11 Markaz, Islamabad">
  <link rel="canonical" href="https://thefifthwall.pk/portfolio">

  <meta property="og:type" content="website">
  <meta property="og:url" content="https://thefifthwall.pk/portfolio">
  <meta property="og:site_name" content="The Fifth Wall Architecture Studio">
  <meta property="og:title" content="Selected Architectural &amp; Interior Works | The Fifth Wall">
  <meta property="og:description" content="Built residential villas, executive headquarters, and commercial flagship interiors across Islamabad, Lahore, and Pakistan.">
  <meta property="og:image" content="https://thefifthwall.pk/images/projects/house-923/house-923-exterior.jpg">
  <meta name="twitter:card" content="summary_large_image">
  <meta name="twitter:title" content="Architecture &amp; Interior Portfolio | The Fifth Wall">
  <meta name="twitter:description" content="Completed residential and commercial commissions across Islamabad, Lahore, and Pakistan.">
  <meta name="twitter:image" content="https://thefifthwall.pk/images/projects/house-923/house-923-exterior.jpg">

  <link rel="icon" type="image/svg+xml" href="/images/favicons/favicon-pakistan.svg">
  <link rel="icon" type="image/png" sizes="32x32" href="/images/favicons/favicon-pakistan-32.png">
  <link rel="apple-touch-icon" sizes="180x180" href="/images/favicons/favicon-pakistan-180.png">
  <link rel="shortcut icon" href="/favicon.ico">
  <link rel="preload" as="image" href="/images/projects/house-923/house-923-exterior.jpg">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="__FONT_URL__" rel="stylesheet" media="print" onload="this.media='all'">
  <noscript><link href="__FONT_URL__" rel="stylesheet"></noscript>

  <script type="application/ld+json">
  {
    "@context": "https://schema.org",
    "@type": "BreadcrumbList",
    "itemListElement": [
      { "@type": "ListItem", "position": 1, "name": "Home", "item": "https://thefifthwall.pk/" },
      { "@type": "ListItem", "position": 2, "name": "Portfolio", "item": "https://thefifthwall.pk/portfolio" }
    ]
  }
  </script>
  <script type="application/ld+json">
  {
    "@context": "https://schema.org",
    "@type": "CollectionPage",
    "name": "Selected Architectural & Interior Design Works — The Fifth Wall",
    "url": "https://thefifthwall.pk/portfolio",
    "description": "Portfolio of completed residential architecture, luxury villa interiors, corporate offices, and commercial spaces by The Fifth Wall Architecture Studio.",
    "isPartOf": { "@id": "https://thefifthwall.pk/#website" },
    "about": { "@id": "https://thefifthwall.pk/#studio" },
    "mainEntity": {
      "@type": "ItemList",
      "itemListElement": [
        { "@type": "ListItem", "position": 1, "name": "House 923 · Naval Anchorage, Islamabad", "url": "https://thefifthwall.pk/projects/house-923-naval-anchorage-islamabad" },
        { "@type": "ListItem", "position": 2, "name": "Office G-9 Markaz · Islamabad", "url": "https://thefifthwall.pk/projects/office-g9-markaz-islamabad" },
        { "@type": "ListItem", "position": 3, "name": "Osama House · Lahore", "url": "https://thefifthwall.pk/projects/osama-house-lahore" },
        { "@type": "ListItem", "position": 4, "name": "Mehak Salon & Academy · Swat, KPK", "url": "https://thefifthwall.pk/projects/mehak-salon-swat" }
      ]
    }
  }
  </script>

  <style>
    :root { --bg:#FAFAF8; --ch:#1F1F1F; --ch-dark:#141414; --br:#8C6A3B; --br-light:#B28D5A; --br-soft:rgba(140,106,59,0.12); --sg:#555552; --sg-light:#8E8D88; --wh:#FFFFFF; --border:#E8E6E1; --serif:'Cormorant Garamond',Georgia,serif; --sans:'Jost',-apple-system,BlinkMacSystemFont,sans-serif; }
    *,*::before,*::after { box-sizing:border-box; margin:0; padding:0; }
    body { background:var(--bg); color:var(--ch); font-family:var(--sans); font-weight:300; line-height:1.75; -webkit-font-smoothing:antialiased; }
    a { color:inherit; text-decoration:none; }
    img { max-width:100%; display:block; }
    .container { max-width:1180px; margin:0 auto; padding:0 28px; }
    .site-header { position:sticky; top:0; z-index:100; background:rgba(250,250,248,0.96); backdrop-filter:blur(10px); border-bottom:1px solid var(--border); }
    .nav-inner { max-width:1240px; margin:0 auto; padding:0 28px; height:74px; display:flex; align-items:center; justify-content:space-between; gap:20px; }
    .logo-img { height:42px; width:auto; }
    .nav-menu { list-style:none; display:flex; gap:20px; }
    .nav-menu a { font-size:0.72rem; letter-spacing:0.14em; text-transform:uppercase; color:var(--sg); transition:color .2s; }
    .nav-menu a:hover, .nav-menu a.active { color:var(--br); }
    .btn { display:inline-flex; align-items:center; gap:8px; padding:12px 22px; font-size:0.73rem; letter-spacing:0.14em; text-transform:uppercase; font-weight:500; transition:all .25s; cursor:pointer; }
    .btn-dark { background:var(--ch); color:#fff; border:1px solid var(--ch); } .btn-dark:hover { background:var(--br); border-color:var(--br); }
    .btn-line { border:1px solid var(--ch); background:transparent; color:var(--ch); } .btn-line:hover { background:var(--ch); color:#fff; }
    .hero { padding:64px 0 44px; border-bottom:1px solid var(--border); }
    .breadcrumbs { font-size:0.74rem; letter-spacing:0.08em; text-transform:uppercase; color:var(--sg-light); margin-bottom:16px; }
    .breadcrumbs a:hover { color:var(--br); }
    .eyebrow { display:inline-block; font-size:0.72rem; letter-spacing:0.18em; text-transform:uppercase; color:var(--br); font-weight:500; margin-bottom:12px; }
    h1 { font-family:var(--serif); font-size:clamp(2.4rem,4.8vw,3.8rem); font-weight:500; line-height:1.1; color:var(--ch-dark); margin-bottom:18px; }
    .lead { font-size:1.06rem; color:var(--sg); max-width:780px; margin-bottom:30px; }
    .filter-bar { display:flex; flex-wrap:wrap; gap:10px; }
    .filter-btn { padding:8px 18px; border:1px solid var(--border); background:var(--wh); color:var(--sg); font-family:var(--sans); font-size:0.74rem; letter-spacing:0.12em; text-transform:uppercase; cursor:pointer; transition:all .2s; }
    .filter-btn:hover, .filter-btn.active { background:var(--ch); color:#fff; border-color:var(--ch); }
    .portfolio-section { padding:56px 0 80px; }
    .proj-list { display:grid; gap:44px; }
    .work-card { display:grid; grid-template-columns:1.15fr 1fr; background:var(--wh); border:1px solid var(--border); overflow:hidden; transition:border-color .25s; }
    .work-card:hover { border-color:var(--br); }
    .work-media { position:relative; min-height:360px; overflow:hidden; }
    .work-media img { width:100%; height:100%; object-fit:cover; transition:transform .5s ease; }
    .work-card:hover .work-media img { transform:scale(1.03); }
    .work-badge { position:absolute; top:16px; left:16px; background:rgba(20,20,20,0.84); color:#fff; padding:5px 12px; font-size:0.68rem; letter-spacing:0.12em; text-transform:uppercase; }
    .work-body { padding:38px 36px; display:flex; flex-direction:column; justify-content:center; }
    .work-loc { font-size:0.74rem; letter-spacing:0.14em; text-transform:uppercase; color:var(--br); font-weight:500; margin-bottom:8px; }
    .work-body h2 { font-family:var(--serif); font-size:clamp(1.75rem,2.8vw,2.25rem); font-weight:500; line-height:1.2; color:var(--ch-dark); margin-bottom:14px; }
    .work-body p { font-size:0.96rem; color:var(--sg); margin-bottom:20px; }
    .tag-row { display:flex; flex-wrap:wrap; gap:8px; margin-bottom:26px; }
    .tag { font-size:0.7rem; letter-spacing:0.08em; text-transform:uppercase; padding:4px 10px; background:#F4F3F0; color:var(--sg); }
    .work-actions { display:flex; flex-wrap:wrap; gap:12px; margin-top:auto; }
    .typology-band { background:#F4F3F0; border-top:1px solid var(--border); padding:64px 0; }
    .typology-grid { display:grid; grid-template-columns:repeat(3,1fr); gap:20px; margin-top:24px; }
    .typ-card { background:var(--wh); border:1px solid var(--border); padding:26px; transition:border-color .25s; }
    .typ-card:hover { border-color:var(--br); }
    .typ-card span { font-size:0.7rem; letter-spacing:0.14em; text-transform:uppercase; color:var(--br); font-weight:500; }
    .typ-card h3 { font-family:var(--serif); font-size:1.45rem; font-weight:500; margin:6px 0 8px; color:var(--ch-dark); }
    .typ-card p { font-size:0.9rem; color:var(--sg); }
    .cta-band { background:var(--ch-dark); color:#fff; padding:64px 0; text-align:center; }
    .cta-band h2 { font-family:var(--serif); font-size:clamp(1.9rem,3.4vw,2.6rem); font-weight:500; margin-bottom:14px; }
    .cta-band p { color:rgba(255,255,255,0.74); max-width:620px; margin:0 auto 26px; }
    .cta-band .btn-dark { background:var(--br); border-color:var(--br); } .cta-band .btn-dark:hover { background:var(--br-light); border-color:var(--br-light); }
    .cta-band .btn-line { border-color:rgba(255,255,255,0.4); color:#fff; } .cta-band .btn-line:hover { background:#fff; color:var(--ch-dark); }
    .site-footer { background:var(--ch-dark); color:rgba(255,255,255,0.7); padding:36px 0; border-top:1px solid rgba(255,255,255,0.08); font-size:0.82rem; }
    .footer-row { display:flex; flex-wrap:wrap; justify-content:space-between; gap:16px; }
    .footer-row a:hover { color:var(--br-light); }
    @media (max-width: 960px) {
      .nav-inner { height:auto; padding:10px 20px 8px; flex-wrap:wrap; row-gap:8px; }
      .logo-img { height:36px; }
      .nav-inner > nav { order:3; width:100%; overflow-x:auto; -webkit-overflow-scrolling:touch; scrollbar-width:none; padding:2px 0 4px; }
      .nav-inner > nav::-webkit-scrollbar { display:none; }
      .nav-menu { display:flex !important; gap:6px; width:max-content; }
      .nav-menu a { font-size:0.70rem; letter-spacing:0.08em; white-space:nowrap; padding:5px 12px; background:rgba(31,31,31,0.04); border:1px solid rgba(31,31,31,0.08); border-radius:20px; color:var(--ch); display:inline-block; }
      .nav-menu a:hover, .nav-menu a.active { background:var(--ch); color:#fff; border-color:var(--ch); }
      .nav-inner > .btn { padding:7px 14px; font-size:0.68rem; border-radius:20px; }
      .work-card { grid-template-columns:1fr; }
      .work-media { min-height:250px; max-height:320px; }
      .work-body { padding:26px 22px; }
      .typology-grid { grid-template-columns:1fr; }
    }
  </style>
</head>
<body>
  <header class="site-header">
    <div class="nav-inner">
      <a href="/" aria-label="The Fifth Wall Homepage"><img src="/images/brand/the-fifth-wall-logo-transparent.png" alt="The Fifth Wall Architecture Studio Logo" class="logo-img" width="400" height="224"></a>
      <nav aria-label="Primary Navigation">
        <ul class="nav-menu">
          <li><a href="/#about">Studio</a></li>
          <li><a href="/services">Services</a></li>
          <li><a href="/portfolio" class="active">Portfolio</a></li>
          <li><a href="/cost-estimator">Cost Estimator</a></li>
          <li><a href="/blog">Journal</a></li>
          <li><a href="/#contact">Contact</a></li>
        </ul>
      </nav>
      <a href="https://wa.me/923437761250?text=Hi%2C%20I%20viewed%20your%20architectural%20portfolio%20on%20thefifthwall.pk%20and%20would%20like%20to%20discuss%20a%20project." target="_blank" rel="noopener noreferrer" class="btn btn-dark">Start a Project</a>
    </div>
  </header>

  <main>
    <section class="hero">
      <div class="container">
        <nav class="breadcrumbs" aria-label="Breadcrumb"><a href="/">Home</a> / <span>Selected Works</span></nav>
        <span class="eyebrow">Built Architecture &amp; Turnkey Interiors</span>
        <h1>Selected Studio Commissions</h1>
        <p class="lead">Every project below was conceived and detailed by The Fifth Wall—integrating spatial planning, municipal approvals, bespoke walnut and stone millwork, and architectural lighting across Islamabad, Rawalpindi, Lahore, and KPK.</p>
        <div class="filter-bar" role="tablist" aria-label="Filter projects by discipline">
          <button class="filter-btn active" onclick="filterWorks('all', this)">All Commissions (4)</button>
          <button class="filter-btn" onclick="filterWorks('residential', this)">Residential Villas (2)</button>
          <button class="filter-btn" onclick="filterWorks('commercial', this)">Commercial &amp; Corporate (2)</button>
          <button class="filter-btn" onclick="filterWorks('interiors', this)">Turnkey Interiors (4)</button>
        </div>
      </div>
    </section>

    <section class="portfolio-section">
      <div class="container proj-list" id="portfolioList">
        <article class="work-card" data-cat="residential interiors">
          <a href="/projects/house-923-naval-anchorage-islamabad" class="work-media">
            <img src="/images/projects/house-923/house-923-exterior.jpg" alt="House 923, Naval Anchorage, Islamabad — Villa exterior with arched openings, red-tiled roofs and an ornate metal gate" width="800" height="560" fetchpriority="high">
            <span class="work-badge">1 Kanal Villa · Architecture &amp; Interiors</span>
          </a>
          <div class="work-body">
            <span class="work-loc">Naval Anchorage &middot; Islamabad</span>
            <h2><a href="/projects/house-923-naval-anchorage-islamabad">House 923 &middot; Naval Anchorage</a></h2>
            <p>A contemporary 1 Kanal private residence pairing cantilevered solar overhangs and a double-height entrance foyer with custom rift-sawn walnut media walls, walk-in glass wardrobes, and monolithic travertine bathrooms.</p>
            <div class="tag-row">
              <span class="tag">6 Room Photos</span>
              <span class="tag">Cantilevered Facade</span>
              <span class="tag">Travertine Baths</span>
              <span class="tag">Turnkey Fit-Out</span>
            </div>
            <div class="work-actions">
              <a href="/projects/house-923-naval-anchorage-islamabad" class="btn btn-dark">Explore Case Study &rarr;</a>
              <a href="/1-kanal-house-design-islamabad" class="btn btn-line">1 Kanal Design Guide</a>
            </div>
          </div>
        </article>

        <article class="work-card" data-cat="commercial interiors">
          <a href="/projects/office-g9-markaz-islamabad" class="work-media">
            <img src="/images/projects/office-g9/office-g9-executive.jpg" alt="Office G-9 Markaz, Islamabad — Executive office with a dark timber desk and slatted wall panelling" width="800" height="560" loading="lazy" decoding="async">
            <span class="work-badge">Executive Corporate Headquarters</span>
          </a>
          <div class="work-body">
            <span class="work-loc">G-9 Markaz &middot; Islamabad</span>
            <h2><a href="/projects/office-g9-markaz-islamabad">Office G-9 Markaz</a></h2>
            <p>An acoustically serene leadership suite in Islamabad featuring floor-to-ceiling custom walnut library joinery, concealed storage, minimal black-framed acoustic glass partitions, and glare-free perimeter cove lighting.</p>
            <div class="tag-row">
              <span class="tag">3 Workspace Photos</span>
              <span class="tag">Walnut Library</span>
              <span class="tag">Acoustic Glazing</span>
              <span class="tag">Corporate HQ</span>
            </div>
            <div class="work-actions">
              <a href="/projects/office-g9-markaz-islamabad" class="btn btn-dark">Explore Case Study &rarr;</a>
              <a href="/interior-designer-islamabad" class="btn btn-line">Interior Design</a>
            </div>
          </div>
        </article>

        <article class="work-card" data-cat="residential interiors">
          <a href="/projects/osama-house-lahore" class="work-media">
            <img src="/images/projects/osama-house/osama-house-staircase.jpg" alt="Osama House Lahore — Sculptural curved marble staircase and luxury interior architecture" width="800" height="560" loading="lazy" decoding="async">
            <span class="work-badge">Luxury Villa Interior Architecture</span>
          </a>
          <div class="work-body">
            <span class="work-loc">Lahore &middot; Punjab</span>
            <h2><a href="/projects/osama-house-lahore">Osama House &middot; Lahore</a></h2>
            <p>Designed for an executive family in Lahore, centered on a sweeping helical stone staircase with integrated linear LED reveals, midnight-navy velvet acoustic wall panels, book-matched Turkish marble, and bespoke formal dining.</p>
            <div class="tag-row">
              <span class="tag">4 Interior Photos</span>
              <span class="tag">Helical Staircase</span>
              <span class="tag">Turkish Marble</span>
              <span class="tag">Custom Furniture</span>
            </div>
            <div class="work-actions">
              <a href="/projects/osama-house-lahore" class="btn btn-dark">Explore Case Study &rarr;</a>
              <a href="/architects-lahore" class="btn btn-line">Lahore Commissions</a>
            </div>
          </div>
        </article>

        <article class="work-card" data-cat="commercial interiors">
          <a href="/projects/mehak-salon-swat" class="work-media">
            <img src="/images/projects/mehak-salon/mehak-salon-interior.jpg" alt="Mehak Salon & Academy, Swat — Salon interior with backlit fluted partitions and curved ceiling lights" width="800" height="560" loading="lazy" decoding="async">
            <span class="work-badge">Commercial Flagship &amp; Beauty Academy</span>
          </a>
          <div class="work-body">
            <span class="work-loc">Swat &middot; Khyber Pakhtunkhwa</span>
            <h2><a href="/projects/mehak-salon-swat">Mehak Salon &amp; Academy</a></h2>
            <p>A multi-storey commercial landmark uniting energetic hair-styling floors, quiet VIP treatment suites, training masterclass rooms, and an integrated client espresso bar wrapped in curved micro-cement portals and brass islands.</p>
            <div class="tag-row">
              <span class="tag">5 Flagship Photos</span>
              <span class="tag">Micro-Cement Portals</span>
              <span class="tag">Brass Joinery</span>
              <span class="tag">Client Espresso Bar</span>
            </div>
            <div class="work-actions">
              <a href="/projects/mehak-salon-swat" class="btn btn-dark">Explore Case Study &rarr;</a>
              <a href="/services#interiors" class="btn btn-line">Commercial Interiors</a>
            </div>
          </div>
        </article>
      </div>
    </section>

    <section class="typology-band">
      <div class="container">
        <span class="eyebrow">Planning Your Own Build?</span>
        <h2 style="font-family:var(--serif); font-size:clamp(1.9rem,3.4vw,2.5rem); font-weight:500; color:var(--ch-dark);">Explore Residential Design by Plot Size</h2>
        <div class="typology-grid">
          <a href="/10-marla-house-design-islamabad" class="typ-card">
            <span>35' &times; 70' &middot; 2,450 Sqft</span>
            <h3>10 Marla Modern Homes</h3>
            <p>Zero-waste daylight layouts, sculptural 35-foot front elevations &amp; DHA / Bahria approvals.</p>
          </a>
          <a href="/1-kanal-house-design-islamabad" class="typ-card">
            <span>50' &times; 90' &middot; 4,500 Sqft</span>
            <h3>1 Kanal Luxury Villas</h3>
            <p>Double-height foyers, dual kitchens, basement engineering &amp; CDA / DHA compliance.</p>
          </a>
          <a href="/farmhouse-architects-islamabad" class="typ-card">
            <span>2 Kanal to 10+ Kanal</span>
            <h3>Farmhouses &amp; Contour Estates</h3>
            <p>Master-planned estates for Gulberg Greens, Chak Shahzad, Bani Gala &amp; sloping plots.</p>
          </a>
        </div>
      </div>
    </section>

    <section class="cta-band">
      <div class="container">
        <h2>Start Your Architectural Brief</h2>
        <p>Model your turnkey construction budget online in 30 seconds or meet our principal architects at 2nd Floor, Olympus Mall, F-11 Markaz, Islamabad.</p>
        <div style="display:flex; flex-wrap:wrap; justify-content:center; gap:14px;">
          <a href="/cost-estimator" class="btn btn-dark">Calculate Turnkey Budget &rarr;</a>
          <a href="https://wa.me/923437761250?text=Hi%2C%20I%20explored%20your%20portfolio%20on%20thefifthwall.pk%20and%20would%20like%20to%20book%20a%20discovery%20consultation." target="_blank" rel="noopener noreferrer" class="btn btn-line">WhatsApp +92 343 776 1250</a>
        </div>
      </div>
    </section>
  </main>

  <footer class="site-footer">
    <div class="container footer-row">
      <span>&copy; 2026 The Fifth Wall Architecture Studio &bull; 2nd Floor, Olympus Mall, F-11 Markaz, Islamabad, 44000 &bull; <a href="/privacy" style="color:inherit">Privacy</a></span>
      <span><a href="/">Home</a> &middot; <a href="/services">Services</a> &middot; <a href="/cost-estimator">Cost Estimator</a> &middot; <a href="/blog">Journal</a> &middot; <a href="/architects-islamabad">Islamabad</a> &middot; <a href="/architects-rawalpindi">Rawalpindi</a> &middot; <a href="/architects-lahore">Lahore</a></span>
    </div>
  </footer>

  <script>
    function filterWorks(cat, btn) {
      document.querySelectorAll('.filter-btn').forEach(b => b.classList.remove('active'));
      if (btn) btn.classList.add('active');
      document.querySelectorAll('.work-card').forEach(card => {
        const cats = card.getAttribute('data-cat') || '';
        card.style.display = (cat === 'all' || cats.includes(cat)) ? 'grid' : 'none';
      });
    }
  </script>
  <script src="/js/analytics.js" defer></script>
</body>
</html>
'@

$html = $html.Replace("__FONT_URL__", $fontUrl)
[System.IO.File]::WriteAllText((Join-Path $root "portfolio.html"), $html, $utf8NoBom)
Write-Output "Generated: portfolio.html"
