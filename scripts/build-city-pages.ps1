# Generates local SEO landing pages: /architects-islamabad, /architects-rawalpindi, /architects-lahore
$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)

function EscH([string]$s) { if (-not $s) { return "" }; return $s.Replace("&","&amp;").Replace("<","&lt;").Replace(">","&gt;").Replace('"',"&quot;") }
function EscJ([string]$s) { if (-not $s) { return "" }; return ($s -replace '\\','\\' -replace '"','\"') }

$cities = @(
  @{
    slug = "architects-islamabad"; city = "Islamabad"; region = "Islamabad Capital Territory"
    title = "Architects in Islamabad | Luxury Homes | The Fifth Wall"
    desc  = "Islamabad architecture & interior studio. Custom 1 & 2 Kanal homes, CDA & DHA approvals, and turnkey construction across F, E & G sectors."
    h1 = "Architects &amp; Interior Designers in Islamabad"
    eyebrow = "Islamabad Headquarters"
    intro = "The Fifth Wall is headquartered at 2nd Floor, Olympus Mall, F-11 Markaz, Islamabad. We design and deliver bespoke residences, commercial interiors and turnkey builds across the capital, so you work with one studio from the first sketch and the CDA or DHA submission all the way to the final interior finish."
    hero = "/images/projects/house-923/house-923-exterior.jpg"
    heroAlt = "House 923 in Naval Anchorage, Islamabad, a villa with arched openings and red-tiled roofs designed by The Fifth Wall"
    areas = @("E-7, F-6, F-7 &amp; F-8", "F-10 &amp; F-11", "G-9, G-10 &amp; G-11", "DHA Islamabad", "Naval Anchorage", "Bahria Town Islamabad", "Gulberg Greens", "B-17 &amp; Park Enclave")
    authority = "Our in-house team prepares and follows up on submission drawings for the <strong>Capital Development Authority (CDA)</strong> and housing authorities such as <strong>DHA Islamabad</strong> and <strong>Naval Anchorage</strong>. We plan setbacks, covered area, basements and height from day one, which keeps approval delays to a minimum."
    delivery = "As our home city, Islamabad gets our full service: architecture, structural coordination, interiors, landscape, custom joinery and on-site turnkey supervision."
    projects = @(
      @{ name = "House 923 &middot; Naval Anchorage"; type = "Residential Architecture &amp; Interiors"; img = "/images/projects/house-923/project-house-923.jpg"; href = "/projects/house-923-naval-anchorage-islamabad" },
      @{ name = "Office G-9 Markaz"; type = "Corporate Interior Architecture"; img = "/images/projects/office-g9/project-office-g9.jpg"; href = "/projects/office-g9-markaz-islamabad" }
    )
    faqs = @(
      @{ q = "Do you handle CDA building plan approval in Islamabad?"; a = "Yes. We prepare architectural submission drawings that comply with the CDA building regulations, coordinate the structural and services drawings, and support you through the approval process before construction starts." },
      @{ q = "Which Islamabad sectors and societies do you work in?"; a = "We work across CDA sectors including E-7, F-6 to F-11 and G-9 to G-11, as well as DHA Islamabad, Naval Anchorage, Bahria Town, Gulberg Greens and B-17." },
      @{ q = "Can you design and build a 1 Kanal house in Islamabad on a turnkey basis?"; a = "Yes. We offer turnkey design-and-build for 5 Marla to 4 Kanal+ plots in Islamabad, covering architecture, approvals, construction supervision and interiors under one contract. Use our cost estimator for an early budget." },
      @{ q = "How do I start a project with your Islamabad studio?"; a = "Message us on WhatsApp at +92 343 776 1250 to book a free 30-minute discovery consultation with our principal team." }
    )
    articles = @("navigating-cda-building-byelaws-islamabad", "designing-1-kanal-luxury-residences-in-islamabad", "seismic-zone-2b-3-engineering-in-islamabad")
  },
  @{
    slug = "architects-rawalpindi"; city = "Rawalpindi"; region = "Punjab"
    title = "Architects in Rawalpindi | Bahria & DHA | The Fifth Wall"
    desc  = "Rawalpindi architects for custom homes in Bahria Town, DHA & Askari. RDA approvals, interiors, and turnkey construction from our twin-city studio."
    h1 = "Architects &amp; Interior Designers in Rawalpindi"
    eyebrow = "Twin-City Practice"
    intro = "Rawalpindi is right next door to our F-11 Markaz, Islamabad studio, so you get the same hands-on team from concept to completion. That includes regular site visits, close supervision of contractors and one point of accountability for design, approvals and interiors."
    hero = "/images/projects/osama-house/project-osama-house.jpg"
    heroAlt = "Contemporary luxury residence designed by The Fifth Wall architecture studio"
    areas = @("Bahria Town (all phases)", "DHA Phase I &amp; II", "Askari Housing Schemes", "Gulraiz &amp; Chaklala Scheme III", "Satellite Town", "Saddar &amp; Cantonment areas", "PWD &amp; Police Foundation", "Adyala &amp; Chakri Road")
    authority = "We prepare submission drawings for the <strong>Rawalpindi Development Authority (RDA)</strong>, <strong>Bahria Town</strong>, <strong>DHA</strong> and the relevant <strong>Cantonment Boards</strong>. Each one has its own setback, height and covered-area rules, and we design to them from the start."
    delivery = "Rawalpindi gets our full service, including on-site turnkey supervision, because our team covers both twin cities every day."
    projects = @()
    faqs = @(
      @{ q = "Do you take on architecture projects in Bahria Town and DHA Rawalpindi?"; a = "Yes. We design custom residences and interiors across Bahria Town, DHA Phase I and II, Askari schemes and other Rawalpindi societies, and we prepare drawings to each society's building rules." },
      @{ q = "Can you get my house plan approved by RDA or a Cantonment Board?"; a = "We prepare compliant architectural submission drawings and coordinate the structural and services sets that RDA, Cantonment Boards and private housing societies require for approval." },
      @{ q = "Do you offer turnkey construction in Rawalpindi?"; a = "Yes. Because our studio covers both Islamabad and Rawalpindi, we offer full turnkey design-and-build with on-site supervision for 5 Marla to 4 Kanal+ plots." },
      @{ q = "How do I get a construction cost estimate for Rawalpindi?"; a = "Try our online cost estimator for a quick budget range, then message us on WhatsApp at +92 343 776 1250 for a detailed consultation." }
    )
    articles = @("navigating-cda-rda-dha-building-regulations-2026", "turnkey-contracting-vs-item-rate-grey-structure", "warm-architecture")
  },
  @{
    slug = "architects-lahore"; city = "Lahore"; region = "Punjab"
    title = "Architects in Lahore | Luxury Homes | The Fifth Wall"
    desc  = "Luxury home & interior design for Lahore. Custom homes in DHA, Bahria Town & Gulberg, LDA-ready drawings, 3D renders, and scheduled site visits."
    h1 = "Architects &amp; Interior Designers for Lahore"
    eyebrow = "Lahore Commissions"
    intro = "Lahore homeowners and developers work with The Fifth Wall for bespoke residential architecture and luxury interiors. We deliver full design packages, photorealistic 3D visualisation and construction drawings, and we coordinate with your chosen contractor through scheduled site visits."
    hero = "/images/projects/osama-house/osama-house-lounge.jpg"
    heroAlt = "Osama House luxury interior lounge in Lahore designed by The Fifth Wall"
    areas = @("DHA Lahore (all phases)", "Bahria Town Lahore", "Gulberg", "Model Town", "Johar Town", "Lake City", "Valencia &amp; State Life", "Raiwind Road farmhouses")
    authority = "We prepare architectural drawings to the requirements of the <strong>Lahore Development Authority (LDA)</strong>, <strong>DHA Lahore</strong> and <strong>Bahria Town Lahore</strong>, and coordinate with local structural engineers so your submission set is ready for approval."
    delivery = "For Lahore projects we provide architecture, interior design, 3D visualisation, construction drawings and bespoke joinery design, with site visits scheduled at key construction stages."
    projects = @(
      @{ name = "Osama House &middot; Lahore"; type = "Luxury Villa Interior Architecture"; img = "/images/projects/osama-house/project-osama-house.jpg"; href = "/projects/osama-house-lahore" }
    )
    faqs = @(
      @{ q = "Do you design houses in DHA Lahore and Bahria Town Lahore?"; a = "Yes. We design custom residences and luxury interiors for DHA Lahore, Bahria Town Lahore, Gulberg, Model Town, Lake City and other Lahore communities." },
      @{ q = "How do you manage Lahore projects from Islamabad?"; a = "Design development, 3D visualisation and drawings are produced in our studio and reviewed with you online or in person. We then coordinate with your local contractor and visit the site at key construction stages." },
      @{ q = "Can you prepare LDA-compliant drawings?"; a = "Yes. We prepare architectural drawings to LDA and housing-society requirements and coordinate with structural engineers to complete the submission set." },
      @{ q = "How do I start a Lahore project with The Fifth Wall?"; a = "Message us on WhatsApp at +92 343 776 1250 with your plot size and location to book a free discovery consultation." }
    )
    articles = @("warm-architecture", "monolithic-travertine-and-rift-cut-walnut", "turnkey-contracting-vs-item-rate-grey-structure")
  }
)

# Load journal titles for related links
$journalTitles = @{}
Get-ChildItem (Join-Path $root "journal\*.html") | ForEach-Object {
  $c = [System.IO.File]::ReadAllText($_.FullName)
  if ($c -match '<h1 class="article-title">(.*?)</h1>') { $journalTitles[$_.BaseName] = $matches[1] }
}

foreach ($c in $cities) {
  $url = "https://thefifthwall.pk/$($c.slug)"
  $wa = [uri]::EscapeDataString("Hi, I'm planning a project in $($c.city) and would like to consult The Fifth Wall.")

  $areasHtml = ($c.areas | ForEach-Object { "            <li>$_</li>" }) -join "`n"
  $faqHtml = ($c.faqs | ForEach-Object { "          <details class=`"faq-item`"><summary>$(EscH $_.q)</summary><p>$(EscH $_.a)</p></details>" }) -join "`n"
  $faqLd = ($c.faqs | ForEach-Object { "      { `"@type`": `"Question`", `"name`": `"$(EscJ $_.q)`", `"acceptedAnswer`": { `"@type`": `"Answer`", `"text`": `"$(EscJ $_.a)`" } }" }) -join ",`n"
  $articleHtml = ($c.articles | Where-Object { $journalTitles.ContainsKey($_) } | ForEach-Object { "          <a href=`"/journal/$_`" class=`"link-card`"><span class=`"lc-label`">Studio Journal</span><span class=`"lc-title`">$($journalTitles[$_])</span></a>" }) -join "`n"
  $otherCities = ($cities | Where-Object { $_.slug -ne $c.slug } | ForEach-Object { "<a href=`"/$($_.slug)`">Architects in $($_.city)</a>" }) -join " &middot; "

  $projectsSection = ""
  if ($c.projects.Count -gt 0) {
    $cards = ($c.projects | ForEach-Object { $ph = if ($_.href) { $_.href } else { "/#portfolio" }; "          <a href=`"$ph`" class=`"proj-card`"><img src=`"$($_.img)`" alt=`"$($_.name -replace '&middot;','-') by The Fifth Wall`" width=`"600`" height=`"420`" loading=`"lazy`"><div class=`"proj-body`"><h3>$($_.name)</h3><span>$($_.type)</span></div></a>" }) -join "`n"
    $projectsSection = @"
    <section class="section alt">
      <div class="container">
        <span class="eyebrow">Selected Work in $($c.city)</span>
        <h2 class="section-title">Recent $($c.city) Commissions</h2>
        <div class="proj-grid">
$cards
        </div>
      </div>
    </section>
"@
  }

  $html = @"
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>$(EscH $c.title)</title>
  <meta name="description" content="$(EscH $c.desc)">
  <meta name="robots" content="index, follow, max-image-preview:large, max-snippet:-1, max-video-preview:-1">
  <meta name="geo.placename" content="$($c.city)">
  <link rel="canonical" href="$url">
  <meta property="og:type" content="website">
  <meta property="og:url" content="$url">
  <meta property="og:site_name" content="The Fifth Wall Architecture Studio">
  <meta property="og:title" content="$(EscH $c.title)">
  <meta property="og:description" content="$(EscH $c.desc)">
  <meta property="og:image" content="https://thefifthwall.pk$($c.hero)">
  <meta name="twitter:card" content="summary_large_image">
  <meta name="twitter:title" content="$(EscH $c.title)">
  <meta name="twitter:description" content="$(EscH $c.desc)">
  <meta name="twitter:image" content="https://thefifthwall.pk$($c.hero)">
  <link rel="icon" type="image/svg+xml" href="/images/favicons/favicon-pakistan.svg">
  <link rel="icon" type="image/png" sizes="32x32" href="/images/favicons/favicon-pakistan-32.png">
  <link rel="apple-touch-icon" sizes="180x180" href="/images/favicons/favicon-pakistan-180.png">
  <link rel="shortcut icon" href="/favicon.ico">
  <link rel="preload" as="image" href="$($c.hero)">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,400;0,500;0,600;1,400&family=Jost:wght@300;400;500;600&display=swap" rel="stylesheet" media="print" onload="this.media='all'">
  <noscript><link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,400;0,500;0,600;1,400&family=Jost:wght@300;400;500;600&display=swap" rel="stylesheet"></noscript>

  <script type="application/ld+json">
  {
    "@context": "https://schema.org",
    "@type": "BreadcrumbList",
    "itemListElement": [
      { "@type": "ListItem", "position": 1, "name": "Home", "item": "https://thefifthwall.pk/" },
      { "@type": "ListItem", "position": 2, "name": "Architects in $($c.city)", "item": "$url" }
    ]
  }
  </script>
  <script type="application/ld+json">
  {
    "@context": "https://schema.org",
    "@type": "Service",
    "name": "Architecture & Interior Design in $($c.city)",
    "serviceType": "Architecture, Interior Design & Turnkey Construction",
    "url": "$url",
    "areaServed": { "@type": "City", "name": "$($c.city)", "containedInPlace": { "@type": "AdministrativeArea", "name": "$($c.region)" } },
    "provider": {
      "@type": "HomeAndConstructionBusiness",
      "@id": "https://thefifthwall.pk/#studio",
      "name": "The Fifth Wall",
      "url": "https://thefifthwall.pk/",
      "telephone": "+923437761250",
      "address": { "@type": "PostalAddress", "streetAddress": "2nd Floor, Olympus Mall, F-11 Markaz", "addressLocality": "Islamabad", "addressRegion": "Islamabad Capital Territory", "postalCode": "44000", "addressCountry": "PK" }
    }
  }
  </script>
  <script type="application/ld+json">
  {
    "@context": "https://schema.org",
    "@type": "FAQPage",
    "mainEntity": [
$faqLd
    ]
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
    .nav-menu { list-style:none; display:flex; gap:22px; }
    .nav-menu a { font-size:0.72rem; letter-spacing:0.14em; text-transform:uppercase; color:var(--sg); transition:color .2s; }
    .nav-menu a:hover { color:var(--br); }
    .btn { display:inline-flex; align-items:center; gap:8px; padding:13px 24px; font-size:0.74rem; letter-spacing:0.14em; text-transform:uppercase; font-weight:500; transition:all .25s; }
    .btn-dark { background:var(--ch); color:#fff; } .btn-dark:hover { background:var(--br); }
    .btn-line { border:1px solid var(--ch); } .btn-line:hover { background:var(--ch); color:#fff; }
    .hero { padding:64px 0 72px; }
    .hero-grid { display:grid; grid-template-columns:1.05fr 1fr; gap:56px; align-items:center; }
    .breadcrumbs { font-size:0.74rem; letter-spacing:0.08em; text-transform:uppercase; color:var(--sg-light); margin-bottom:20px; }
    .breadcrumbs a:hover { color:var(--br); }
    .eyebrow { display:inline-block; font-size:0.72rem; letter-spacing:0.18em; text-transform:uppercase; color:var(--br); font-weight:500; margin-bottom:14px; }
    h1 { font-family:var(--serif); font-size:clamp(2.3rem,4.6vw,3.6rem); font-weight:500; line-height:1.1; color:var(--ch-dark); margin-bottom:20px; }
    .lead { font-size:1.08rem; color:var(--sg); margin-bottom:30px; }
    .hero-actions { display:flex; flex-wrap:wrap; gap:12px; }
    .hero-media img { width:100%; height:460px; object-fit:cover; border:1px solid var(--border); }
    .section { padding:72px 0; border-top:1px solid var(--border); }
    .section.alt { background:#F4F3F0; }
    .section-title { font-family:var(--serif); font-size:clamp(1.9rem,3.4vw,2.6rem); font-weight:500; line-height:1.2; color:var(--ch-dark); margin-bottom:22px; }
    .two-col { display:grid; grid-template-columns:1fr 1fr; gap:48px; }
    .two-col p { color:#333330; margin-bottom:16px; }
    .area-list { list-style:none; display:grid; grid-template-columns:1fr 1fr; gap:10px 20px; }
    .area-list li { padding:10px 14px; background:var(--wh); border:1px solid var(--border); font-size:0.94rem; }
    .svc-grid { display:grid; grid-template-columns:repeat(3,1fr); gap:20px; }
    .svc-card { background:var(--wh); border:1px solid var(--border); padding:26px; transition:border-color .25s, transform .25s; }
    .svc-card:hover { border-color:var(--br); transform:translateY(-3px); }
    .svc-card h3 { font-family:var(--serif); font-size:1.35rem; font-weight:500; margin-bottom:8px; color:var(--ch-dark); }
    .svc-card p { font-size:0.92rem; color:var(--sg); }
    .proj-grid { display:grid; grid-template-columns:repeat(auto-fit,minmax(300px,560px)); gap:24px; }
    .proj-card { background:var(--wh); border:1px solid var(--border); overflow:hidden; }
    .proj-card img { width:100%; height:300px; object-fit:cover; }
    .proj-body { padding:18px 22px; }
    .proj-body h3 { font-family:var(--serif); font-size:1.35rem; font-weight:500; }
    .proj-body span { font-size:0.8rem; color:var(--br); letter-spacing:0.08em; text-transform:uppercase; }
    .faq-item { background:var(--wh); border:1px solid var(--border); margin-bottom:12px; }
    .faq-item summary { cursor:pointer; padding:18px 22px; font-weight:500; list-style:none; }
    .faq-item summary::-webkit-details-marker { display:none; }
    .faq-item summary::after { content:'+'; float:right; color:var(--br); }
    .faq-item[open] summary::after { content:'\2212'; }
    .faq-item p { padding:0 22px 20px; color:var(--sg); }
    .link-grid { display:grid; grid-template-columns:repeat(3,1fr); gap:18px; }
    .link-card { background:var(--wh); border:1px solid var(--border); padding:22px; display:flex; flex-direction:column; gap:8px; transition:border-color .25s; }
    .link-card:hover { border-color:var(--br); }
    .lc-label { font-size:0.68rem; letter-spacing:0.12em; text-transform:uppercase; color:var(--br); font-weight:500; }
    .lc-title { font-family:var(--serif); font-size:1.2rem; line-height:1.3; color:var(--ch-dark); }
    .cta-band { background:var(--ch-dark); color:#fff; padding:64px 0; text-align:center; }
    .cta-band h2 { font-family:var(--serif); font-size:clamp(1.9rem,3.4vw,2.6rem); font-weight:500; margin-bottom:14px; }
    .cta-band p { color:rgba(255,255,255,0.72); margin-bottom:26px; }
    .cta-band .btn-dark { background:var(--br); } .cta-band .btn-dark:hover { background:var(--br-light); }
    .site-footer { background:var(--ch-dark); color:rgba(255,255,255,0.7); padding:36px 0; border-top:1px solid rgba(255,255,255,0.08); font-size:0.82rem; }
    .footer-row { display:flex; flex-wrap:wrap; justify-content:space-between; gap:16px; }
    .footer-row a:hover { color:var(--br-light); }
    @media (max-width:900px) {
      
      .hero-grid, .two-col { grid-template-columns:1fr; gap:32px; }
      .hero-media img { height:300px; }
      .svc-grid, .link-grid, .proj-grid { grid-template-columns:1fr; }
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
      <a href="/" aria-label="The Fifth Wall Homepage"><img src="/images/brand/the-fifth-wall-logo-transparent.png" alt="The Fifth Wall Architecture Studio Logo" class="logo-img" width="400" height="224"></a>
      <nav aria-label="Primary Navigation">
        <ul class="nav-menu">
          <li><a href="/#about">Studio</a></li>
          <li><a href="/services">Services</a></li>
          <li><a href="/portfolio">Portfolio</a></li>
          <li><a href="/cost-estimator">Cost Estimator</a></li>
          <li><a href="/blog">Journal</a></li>
          <li><a href="/#contact">Contact</a></li>
        </ul>
      </nav>
      <a href="https://wa.me/923437761250?text=$wa" target="_blank" rel="noopener noreferrer" class="btn btn-dark">Start a Project</a>
    </div>
  </header>

  <main>
    <section class="hero">
      <div class="container hero-grid">
        <div>
          <nav class="breadcrumbs" aria-label="Breadcrumb"><a href="/">Home</a> / <span>Architects in $($c.city)</span></nav>
          <span class="eyebrow">$($c.eyebrow)</span>
          <h1>$($c.h1)</h1>
          <p class="lead">$(EscH $c.intro)</p>
          <div class="hero-actions">
            <a href="https://wa.me/923437761250?text=$wa" target="_blank" rel="noopener noreferrer" class="btn btn-dark">Book a Free Consultation</a>
            <a href="/cost-estimator" class="btn btn-line">Estimate Your Build Cost</a>
          </div>
        </div>
        <div class="hero-media"><img src="$($c.hero)" alt="$(EscH $c.heroAlt)" width="1000" height="732" fetchpriority="high"></div>
      </div>
    </section>

    <section class="section">
      <div class="container">
        <span class="eyebrow">What We Do in $($c.city)</span>
        <h2 class="section-title">Architecture, Interiors &amp; Turnkey Delivery</h2>
        <div class="svc-grid">
          <a href="/services#architecture" class="svc-card"><h3>Architectural Planning &amp; Permits</h3><p>Concept design, site planning, and approval-ready submission drawings for $($c.city) authorities.</p></a>
          <a href="/interior-designer-islamabad" class="svc-card"><h3>Luxury Interior Design</h3><p>Space planning, material palettes, ceilings, lighting and complete interior fit-out.</p></a>
          <a href="/services#visualization" class="svc-card"><h3>Photorealistic 3D Renders</h3><p>See your home before construction starts, with exterior and interior CGI.</p></a>
          <a href="/services#landscape" class="svc-card"><h3>Landscape &amp; Terraces</h3><p>Courtyards, lawns, hardscape and outdoor lighting designed alongside the architecture.</p></a>
          <a href="/services#furniture" class="svc-card"><h3>Bespoke Millwork &amp; Furniture</h3><p>Custom joinery, wardrobes, kitchens and built-ins detailed to your spaces.</p></a>
          <a href="/services#management" class="svc-card"><h3>Construction Supervision</h3><p>Quality control and contractor coordination from grey structure to handover.</p></a>
        </div>
      </div>
    </section>

    <section class="section alt">
      <div class="container two-col">
        <div>
          <span class="eyebrow">Approvals &amp; Byelaws</span>
          <h2 class="section-title">Approval-Ready Design for $($c.city)</h2>
          <p>$($c.authority)</p>
          <p>$(EscH $c.delivery)</p>
        </div>
        <div>
          <span class="eyebrow">Areas We Serve</span>
          <h2 class="section-title">Neighbourhoods &amp; Societies</h2>
          <ul class="area-list">
$areasHtml
          </ul>
        </div>
      </div>
    </section>

$projectsSection
    <section class="section">
      <div class="container two-col">
        <div>
          <span class="eyebrow">Plot Sizes</span>
          <h2 class="section-title">From 5 Marla to 4 Kanal+</h2>
          <p>We design for every standard plot size: 5 Marla, 7 Marla, <a href="/10-marla-house-design-islamabad" style="color:var(--br); text-decoration:underline;">10 Marla</a>, <a href="/1-kanal-house-design-islamabad" style="color:var(--br); text-decoration:underline;">1 Kanal</a>, <a href="/farmhouse-architects-islamabad" style="color:var(--br); text-decoration:underline;">2 Kanal, and larger farmhouses &amp; estates</a>. For each plot we plan around the setbacks, sun orientation and how you actually live.</p>
          <p>Want an early budget? Our <a href="/cost-estimator" style="color:var(--br); text-decoration:underline;">construction cost estimator</a> gives you an indicative turnkey range based on plot size and finish level.</p>
        </div>
        <div>
          <span class="eyebrow">Frequently Asked</span>
          <h2 class="section-title">$($c.city) Project FAQs</h2>
$faqHtml
        </div>
      </div>
    </section>

    <section class="section alt">
      <div class="container">
        <span class="eyebrow">Further Reading</span>
        <h2 class="section-title">Guides for $($c.city) Homeowners</h2>
        <div class="link-grid">
$articleHtml
        </div>
        <p style="margin-top:28px; font-size:0.9rem; color:var(--sg);">Also serving: $otherCities</p>
      </div>
    </section>

    <section class="cta-band">
      <div class="container">
        <h2>Planning a Build in $($c.city)?</h2>
        <p>Book a free 30-minute discovery consultation with our principal architects.</p>
        <a href="https://wa.me/923437761250?text=$wa" target="_blank" rel="noopener noreferrer" class="btn btn-dark">WhatsApp +92 343 776 1250</a>
      </div>
    </section>
  </main>

  <footer class="site-footer">
    <div class="container footer-row">
      <span>&copy; 2026 The Fifth Wall Architecture Studio &bull; 2nd Floor, Olympus Mall, F-11 Markaz, Islamabad, 44000 &bull; <a href="/privacy" style="color:inherit">Privacy</a></span>
      <span><a href="/architects-islamabad">Islamabad</a> &middot; <a href="/architects-rawalpindi">Rawalpindi</a> &middot; <a href="/architects-lahore">Lahore</a> &middot; <a href="/services">Services</a> &middot; <a href="/blog">Journal</a></span>
    </div>
  </footer>
  <script src="/js/analytics.js" defer></script>
</body>
</html>
"@

  [System.IO.File]::WriteAllText((Join-Path $root "$($c.slug).html"), $html, $utf8NoBom)
  Write-Output "Generated: $($c.slug).html"
}
