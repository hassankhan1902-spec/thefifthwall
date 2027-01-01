# Generates standalone, Google-Search & Google-Images indexable portfolio case-study pages:
#   /projects/house-923-naval-anchorage-islamabad
#   /projects/office-g9-markaz-islamabad
#   /projects/osama-house-lahore
#   /projects/mehak-salon-swat

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$outDir = Join-Path $root "projects"
New-Item -ItemType Directory -Path $outDir -Force | Out-Null

function EscH([string]$s) { if (-not $s) { return "" }; return $s.Replace("&","&amp;").Replace("<","&lt;").Replace(">","&gt;").Replace('"',"&quot;") }
function EscJ([string]$s) { if (-not $s) { return "" }; return ($s -replace '\\','\\' -replace '"','\"') }

$projects = @(
  @{
    slug = "house-923-naval-anchorage-islamabad"
    name = "House 923 · Naval Anchorage"
    city = "Islamabad"
    title = "House 923 Naval Anchorage Islamabad | Villa Case Study"
    desc = "Inside House 923 in Naval Anchorage, Islamabad: a 1 Kanal modern villa with cantilevered canopies, double-height foyer & travertine baths."
    category = "Residential Architecture &amp; Turnkey Interiors"
    location = "Naval Anchorage, Islamabad"
    scope = "Full Architecture, Society Approvals &amp; Turnkey Interior Fit-Out"
    status = "Completed Residence"
    relatedLink = @{ href = "/1-kanal-house-design-islamabad"; label = "1 Kanal House Design in Islamabad" }
    interiorLink = @{ href = "/interior-designer-islamabad"; label = "Interior Designer in Islamabad" }
    cityLink = @{ href = "/architects-islamabad"; label = "Architects in Islamabad" }
    lead = "Positioned in Islamabad's Naval Anchorage enclave, House 923 unifies geometric cantilevered architecture with warm, tactile interior minimalism—executed under one roof from initial plot planning and society approvals to custom walnut joinery and travertine stone bathrooms."
    narrative = @(
      "Rather than treating exterior elevation and interior decoration as separate commissions, our F-11 Markaz studio designed House 923 from the inside out. Deep cantilevered concrete canopies shield southern and western glazing from Islamabad's peak summer sun while framing views onto private landscaped terraces.",
      "Stepping inside, a soaring double-height entrance foyer establishes immediate vertical drama and natural stack-effect ventilation. Primary family living spaces pair rift-sawn American walnut media walls and book-matched marble surrounds with concealed 2700K cove illumination.",
      "Upstairs and across the private bedroom wing, bespoke floor-to-ceiling walk-in dressing suites with bronze-tinted glass and monolithic honed travertine master bathrooms bring boutique-hotel calm to everyday family life."
    )
    highlights = @(
      "Cantilevered thermal overhangs engineered for Islamabad's sun path &amp; Seismic Zone 2B",
      "Grand double-height entrance foyer with sculptural chandelier &amp; natural daylighting",
      "Custom rift-sawn walnut TV lounge millwork &amp; book-matched marble feature planes",
      "Walk-in dressing suite with integrated linear LED wardrobe lighting",
      "Monolithic travertine master bathroom with floating vanity &amp; frameless glass shower"
    )
    quote = "From architectural drawings and society approvals in Naval Anchorage right down to custom walk-in wardrobes and lighting levels, having one unified studio manage both architecture and interiors eliminated every contractor headache."
    quoteAuthor = "Homeowner · House 923, Naval Anchorage Islamabad"
    images = @(
      @{ src = "/images/projects/house-923/house-923-exterior.jpg"; caption = "Exterior Facade — Geometric cantilevered overhangs, travertine cladding &amp; warm soffit lighting in Naval Anchorage, Islamabad" },
      @{ src = "/images/projects/house-923/house-923-foyer.jpg"; caption = "Double-Height Entrance Foyer — Vertical volume, natural stone flooring &amp; layered ambient illumination" },
      @{ src = "/images/projects/house-923/house-923-tv-lounge.jpg"; caption = "Family TV Lounge — Custom walnut slatted joinery, marble media wall &amp; recessed perimeter lighting" },
      @{ src = "/images/projects/house-923/house-923-master-bed.jpg"; caption = "Master Bedroom Suite — Upholstered headboard paneling, warm neutral palette &amp; acoustic serenity" },
      @{ src = "/images/projects/house-923/house-923-closet.jpg"; caption = "Walk-In Dressing Room — Bespoke floor-to-ceiling glass wardrobes with integrated warm LED strips" },
      @{ src = "/images/projects/house-923/house-923-bathroom.jpg"; caption = "Master Bathroom — Honed travertine stone walls, floating vanity &amp; brushed architectural brass fixtures" }
    )
  },
  @{
    slug = "office-g9-markaz-islamabad"
    name = "Office G-9 Markaz"
    city = "Islamabad"
    title = "Office G-9 Markaz Islamabad | Corporate Interior Case Study"
    desc = "Executive corporate office & walnut library interior in G-9 Markaz, Islamabad with acoustic glass partitions & custom lighting by The Fifth Wall."
    category = "Corporate Headquarters &amp; Executive Interiors"
    location = "G-9 Markaz, Islamabad"
    scope = "Executive Space Planning, Acoustic Partitions, Custom Joinery &amp; Lighting"
    status = "Completed Commercial Workspace"
    relatedLink = @{ href = "/interior-designer-islamabad"; label = "Commercial &amp; Turnkey Interior Architecture" }
    cityLink = @{ href = "/architects-islamabad"; label = "Architects in Islamabad" }
    lead = "Designed for strategic leadership and high-stakes client consultations in G-9 Markaz, Islamabad, this executive headquarters balances acoustic privacy with warm, authoritative materiality."
    narrative = @(
      "Typical commercial offices in Islamabad suffer from harsh fluorescent glare, noisy corridors, and generic modular furniture. Our brief for Office G-9 Markaz was to craft a calm, architectural executive suite that reflects permanence and discretion.",
      "We anchored the principal office and lounge around floor-to-ceiling custom walnut library shelving with concealed cabinetry and integrated shelf illumination. Sound-dampened wall treatments and minimal black-framed acoustic glass partitions preserve natural daylight across the floorplate while keeping boardroom conversations strictly private.",
      "Perimeter architectural cove lighting and glare-free task fixtures ensure comfortable visual focus from morning briefings through evening sessions."
    )
    highlights = @(
      "Floor-to-ceiling bespoke walnut library &amp; display joinery with hidden storage",
      "Acoustic glass partitions delivering confidential meeting privacy without losing daylight",
      "Executive consultation lounge &amp; custom conference furnishings",
      "Glare-free architectural perimeter cove &amp; accent lighting",
      "Turnkey fit-out delivered in an active Islamabad commercial center (G-9 Markaz)"
    )
    quote = "Our G-9 Markaz executive suite feels calm, timeless, and genuinely bespoke—clients notice the acoustic quietude and custom walnut library the moment they step in."
    quoteAuthor = "Executive Principal · G-9 Markaz, Islamabad"
    images = @(
      @{ src = "/images/projects/office-g9/office-g9-executive.jpg"; caption = "Executive Suite — Custom walnut backdrop, architectural desk composition &amp; warm cove lighting in G-9 Markaz, Islamabad" },
      @{ src = "/images/projects/office-g9/office-g9-lounge.jpg"; caption = "Executive Library &amp; Consultation Lounge — Floor-to-ceiling millwork, integrated shelf lighting &amp; tailored seating" },
      @{ src = "/images/projects/office-g9/project-office-g9.jpg"; caption = "Workspace Overview — Cohesive material palette uniting dark timber, matte stone &amp; acoustic glazing" }
    )
  },
  @{
    slug = "osama-house-lahore"
    name = "Osama House · Lahore"
    city = "Lahore"
    title = "Osama House Lahore | Luxury Villa Interior Case Study"
    desc = "Inside Osama House in Lahore: sculptural curved marble staircase, velvet acoustic lounge, formal dining & master suite by The Fifth Wall."
    category = "Luxury Villa Interior Architecture"
    location = "Lahore, Punjab"
    scope = "Complete Interior Architecture, Custom Furniture, Staircase &amp; Lighting Design"
    status = "Completed Private Residence"
    relatedLink = @{ href = "/1-kanal-house-design-islamabad"; label = "Luxury 1 &amp; 2 Kanal Residence Design" }
    interiorLink = @{ href = "/interior-designer-islamabad"; label = "Interior Design by Our Islamabad Studio" }
    cityLink = @{ href = "/architects-lahore"; label = "Architects &amp; Interior Designers in Lahore" }
    lead = "Designed for an executive family in Lahore, Osama House pairs refined architectural restraint with rich, tactile drama—anchored by a sculptural helical staircase, book-matched Turkish marble, and bespoke formal entertaining rooms."
    narrative = @(
      "At the heart of Osama House sits a sweeping curved staircase that acts as a piece of inhabitable sculpture, rising from natural stone treads into an illuminated upper gallery with seamless linear LED reveals.",
      "In the formal drawing and lounge suite, deep midnight-navy velvet acoustic wall panels counterbalance hand-selected Turkish marble slabs and brushed brass accents—giving large family gatherings both visual richness and warm conversational acoustics.",
      "Open-plan formal dining and the private master bedroom suite continue the same disciplined material language: shadow-gap baseboards, custom upholstered joinery, and tailored furniture scaled specifically to each room's proportions."
    )
    highlights = @(
      "Signature sculptural curved staircase with integrated linear step &amp; balustrade illumination",
      "Formal entertaining lounge pairing midnight-navy velvet acoustic panels with Turkish marble",
      "Bespoke open-plan formal dining suite &amp; curated chandelier composition",
      "Tailored master bedroom suite with custom millwork &amp; layered mood lighting",
      "Shadow-gap detailing and custom-proportioned furniture across all reception rooms"
    )
    quote = "Their vision for the central floating staircase and integrated linear LED reveals completely redefined our living spaces. Every detail—from shadow-gap baseboards to imported slab selections—was curated with absolute integrity and technical care."
    quoteAuthor = "Osama Haroon · Private Residence, Lahore"
    images = @(
      @{ src = "/images/projects/osama-house/osama-house-staircase.jpg"; caption = "Sculptural Curved Staircase — Sweeping helical geometry with natural stone treads &amp; warm linear lighting" },
      @{ src = "/images/projects/osama-house/osama-house-lounge.jpg"; caption = "Formal Lounge — Midnight velvet acoustic wall paneling paired with book-matched Turkish marble" },
      @{ src = "/images/projects/osama-house/osama-house-dining.jpg"; caption = "TV Lounge — Marble media wall, slatted timber panelling &amp; lit display shelves" },
      @{ src = "/images/projects/osama-house/osama-house-master-suite.jpg"; caption = "Formal Dining Room — Timber dining table, linear pendant light &amp; full-height curtains" }
    )
  },
  @{
    slug = "mehak-salon-swat"
    name = "Mehak Salon &amp; Academy · Swat"
    city = "Swat, KPK"
    title = "Mehak Salon & Academy Swat | Commercial Architecture Study"
    desc = "Multi-storey luxury salon & beauty academy in Swat, KPK featuring curved micro-cement arches, custom brass styling islands & client cafe."
    category = "Commercial Architecture &amp; Flagship Salon Fit-Out"
    location = "Swat, Khyber Pakhtunkhwa (KPK)"
    scope = "Facade Redesign, Multi-Level Spatial Flow, Custom Brass Millwork &amp; Lighting"
    status = "Completed Commercial Flagship"
    relatedLink = @{ href = "/interior-designer-islamabad"; label = "Turnkey Commercial Interior Architecture" }
    cityLink = @{ href = "/architects-islamabad"; label = "Headquarters: F-11 Markaz, Islamabad" }
    lead = "A multi-storey commercial flagship in Swat, KPK uniting a luxury beauty salon, professional training academy, and client espresso bar inside a calm, sculptural micro-cement and brushed-brass architectural envelope."
    narrative = @(
      "High-traffic salons often struggle with visual clutter, hair-dryer noise, and cramped circulation. For Mehak Salon &amp; Academy, The Fifth Wall re-engineered the entire multi-level building—separating energetic hair-styling floors from quiet VIP facial suites, training classrooms, and an inviting guest coffee lounge.",
      "Softly curved micro-cement archways and fluted architectural wall panels guide visitors intuitively from the reception sanctuary deeper into the plan, while custom brass-framed styling islands incorporate concealed power, flattering high-CRI mirror lighting, and hidden tool storage.",
      "Outside, a crisp modern facade gives the brand an unmistakable landmark presence in Swat after dusk."
    )
    highlights = @(
      "Multi-storey acoustic &amp; functional zoning across salon floor, academy &amp; VIP rooms",
      "Curved micro-cement portals &amp; fluted architectural wall cladding",
      "Custom brass styling islands engineered with high-CRI flattering mirror illumination",
      "Dedicated client espresso bar &amp; lounge sanctuary",
      "Modern illuminated commercial exterior facade &amp; luxury stone washrooms"
    )
    quote = "Transforming a multi-level commercial space into a flowing luxury salon required deep acoustic discipline and spatial finesse. The Fifth Wall delivered curved micro-cement portals, custom brass styling islands, and an intimate client espresso lounge that our clientele constantly admires."
    quoteAuthor = "Mehak J. & Co-Founders · Swat, KPK"
    images = @(
      @{ src = "/images/projects/mehak-salon/mehak-salon-interior.jpg"; caption = "Reception &amp; Waiting Sanctuary — Curved micro-cement archways, fluted cladding &amp; halo cove lighting" },
      @{ src = "/images/projects/mehak-salon/mehak-salon-styling.jpg"; caption = "Hair Styling Floor — Custom brass-accented styling stations with high-CRI mirror illumination" },
      @{ src = "/images/projects/mehak-salon/mehak-salon-cafe.jpg"; caption = "Client Espresso Bar &amp; Lounge — Bespoke counter millwork &amp; warm hospitality lighting" },
      @{ src = "/images/projects/mehak-salon/mehak-salon-washroom.jpg"; caption = "Architectural Washroom Detail — Tactile stone basin, indirect backlighting &amp; brass fittings" },
      @{ src = "/images/projects/mehak-salon/mehak-salon-facade.jpg"; caption = "Completed Exterior Facade — Contemporary commercial landmark elevation in Swat, KPK" }
    )
  }
)

foreach ($proj in $projects) {
  $url = "https://thefifthwall.pk/projects/$($proj.slug)"
  $plainName = ($proj.name -replace '&amp;','&')
  $wa = [uri]::EscapeDataString("Hi, I saw your $plainName case study on thefifthwall.pk and would like to discuss a similar project.")
  $heroImg = $proj.images[0].src

  # Optional extra link, for projects whose relatedLink is not already the interior designer page
  $interiorLinkHtml = ""
  if ($proj.interiorLink) {
    $interiorLinkHtml = " &middot; <a href=`"$($proj.interiorLink.href)`" style=`"color:var(--br); text-decoration:underline;`">$($proj.interiorLink.label)</a>"
  }

  $narrativeHtml = ($proj.narrative | ForEach-Object { "            <p>$(EscH $_)</p>" }) -join "`n"
  $highlightsHtml = ($proj.highlights | ForEach-Object { "            <li>$_</li>" }) -join "`n"

  $galleryHtml = ($proj.images | ForEach-Object {
    @"
          <figure class="gal-item">
            <img src="$($_.src)" alt="$($_.caption -replace '&amp;','&')" width="900" height="620" loading="lazy" decoding="async">
            <figcaption>$($_.caption)</figcaption>
          </figure>
"@
  }) -join "`n"

  $imageObjectsLd = ($proj.images | ForEach-Object {
    "      { `"@type`": `"ImageObject`", `"contentUrl`": `"https://thefifthwall.pk$($_.src)`", `"caption`": `"$(EscJ ($_.caption -replace '&amp;','&'))`", `"creator`": { `"@id`": `"https://thefifthwall.pk/#studio`" } }"
  }) -join ",`n"

  $otherProjects = ($projects | Where-Object { $_.slug -ne $proj.slug } | ForEach-Object {
    @"
          <a href="/projects/$($_.slug)" class="other-card">
            <img src="$($_.images[0].src)" alt="$($_.name -replace '&amp;','&') — The Fifth Wall" width="500" height="340" loading="lazy" decoding="async">
            <div class="other-body">
              <span>$($_.location)</span>
              <h3>$($_.name)</h3>
            </div>
          </a>
"@
  }) -join "`n"

  $fontUrl = "https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,400;0,500;0,600;1,400&family=Jost:wght@300;400;500;600&display=swap"

  $html = @"
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>$(EscH $proj.title)</title>
  <meta name="description" content="$(EscH $proj.desc)">
  <meta name="robots" content="index, follow, max-image-preview:large, max-snippet:-1, max-video-preview:-1">
  <meta name="geo.placename" content="$(EscH $proj.city)">
  <link rel="canonical" href="$url">
  <meta property="og:type" content="article">
  <meta property="og:url" content="$url">
  <meta property="og:site_name" content="The Fifth Wall Architecture Studio">
  <meta property="og:title" content="$(EscH $proj.title)">
  <meta property="og:description" content="$(EscH $proj.desc)">
  <meta property="og:image" content="https://thefifthwall.pk$heroImg">
  <meta name="twitter:card" content="summary_large_image">
  <meta name="twitter:title" content="$(EscH $proj.title)">
  <meta name="twitter:description" content="$(EscH $proj.desc)">
  <meta name="twitter:image" content="https://thefifthwall.pk$heroImg">
  <link rel="icon" type="image/svg+xml" href="/images/favicons/favicon-pakistan.svg">
  <link rel="icon" type="image/png" sizes="32x32" href="/images/favicons/favicon-pakistan-32.png">
  <link rel="apple-touch-icon" sizes="180x180" href="/images/favicons/favicon-pakistan-180.png">
  <link rel="shortcut icon" href="/favicon.ico">
  <link rel="preload" as="image" href="$heroImg">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="$fontUrl" rel="stylesheet" media="print" onload="this.media='all'">
  <noscript><link href="$fontUrl" rel="stylesheet"></noscript>

  <script type="application/ld+json">
  {
    "@context": "https://schema.org",
    "@type": "BreadcrumbList",
    "itemListElement": [
      { "@type": "ListItem", "position": 1, "name": "Home", "item": "https://thefifthwall.pk/" },
      { "@type": "ListItem", "position": 2, "name": "Portfolio", "item": "https://thefifthwall.pk/portfolio" },
      { "@type": "ListItem", "position": 3, "name": "$(EscJ $plainName)", "item": "$url" }
    ]
  }
  </script>
  <script type="application/ld+json">
  {
    "@context": "https://schema.org",
    "@type": "ImageGallery",
    "name": "$(EscJ $plainName) — Architectural Case Study by The Fifth Wall",
    "description": "$(EscJ $proj.desc)",
    "url": "$url",
    "creator": {
      "@type": "HomeAndConstructionBusiness",
      "@id": "https://thefifthwall.pk/#studio",
      "name": "The Fifth Wall",
      "url": "https://thefifthwall.pk/"
    },
    "associatedMedia": [
$imageObjectsLd
    ]
  }
  </script>

  <style>
    :root { --bg:#FAFAF8; --ch:#1F1F1F; --ch-dark:#141414; --br:#8C6A3B; --br-light:#B28D5A; --sg:#555552; --sg-light:#8E8D88; --wh:#FFFFFF; --border:#E8E6E1; --serif:'Cormorant Garamond',Georgia,serif; --sans:'Jost',-apple-system,BlinkMacSystemFont,sans-serif; }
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
    .proj-hero { padding:52px 0 44px; }
    .breadcrumbs { font-size:0.74rem; letter-spacing:0.08em; text-transform:uppercase; color:var(--sg-light); margin-bottom:18px; }
    .breadcrumbs a:hover { color:var(--br); }
    .eyebrow { display:inline-block; font-size:0.72rem; letter-spacing:0.18em; text-transform:uppercase; color:var(--br); font-weight:500; margin-bottom:12px; }
    h1 { font-family:var(--serif); font-size:clamp(2.4rem,4.8vw,3.8rem); font-weight:500; line-height:1.1; color:var(--ch-dark); margin-bottom:18px; }
    .lead { font-size:1.08rem; color:var(--sg); max-width:860px; margin-bottom:32px; }
    .hero-banner { width:100%; max-height:560px; object-fit:cover; border:1px solid var(--border); }
    .fact-bar { background:var(--ch-dark); color:#fff; padding:28px 0; }
    .fact-grid { display:grid; grid-template-columns:repeat(4,1fr); gap:24px; }
    .fact-label { display:block; font-size:0.68rem; letter-spacing:0.14em; text-transform:uppercase; color:var(--br-light); margin-bottom:4px; }
    .fact-val { font-size:0.95rem; color:rgba(255,255,255,0.92); }
    .section { padding:72px 0; border-top:1px solid var(--border); }
    .section.alt { background:#F4F3F0; }
    .section-title { font-family:var(--serif); font-size:clamp(1.9rem,3.4vw,2.6rem); font-weight:500; line-height:1.2; color:var(--ch-dark); margin-bottom:22px; }
    .two-col { display:grid; grid-template-columns:1.2fr 0.9fr; gap:52px; align-items:start; }
    .narrative p { color:#333330; margin-bottom:18px; font-size:1.02rem; }
    .hi-box { background:var(--wh); border:1px solid var(--border); padding:28px; }
    .hi-box h3 { font-family:var(--serif); font-size:1.45rem; font-weight:500; margin-bottom:14px; color:var(--ch-dark); }
    .hi-list { list-style:none; display:grid; gap:12px; }
    .hi-list li { padding-left:18px; position:relative; font-size:0.94rem; color:var(--sg); }
    .hi-list li::before { content:'\2014'; position:absolute; left:0; color:var(--br); }
    .gal-grid { display:grid; grid-template-columns:repeat(2,1fr); gap:28px; }
    .gal-item { background:var(--wh); border:1px solid var(--border); overflow:hidden; }
    .gal-item img { width:100%; height:360px; object-fit:cover; }
    .gal-item figcaption { padding:14px 18px; font-size:0.86rem; color:var(--sg); }
    .quote-box { max-width:860px; margin:0 auto; text-align:center; }
    .quote-box blockquote { font-family:var(--serif); font-size:clamp(1.45rem,2.6vw,2rem); font-style:italic; line-height:1.45; color:var(--ch-dark); margin-bottom:16px; }
    .quote-box cite { font-style:normal; font-size:0.78rem; letter-spacing:0.14em; text-transform:uppercase; color:var(--br); font-weight:500; }
    .other-grid { display:grid; grid-template-columns:repeat(3,1fr); gap:22px; }
    .other-card { background:var(--wh); border:1px solid var(--border); overflow:hidden; transition:border-color .25s, transform .25s; }
    .other-card:hover { border-color:var(--br); transform:translateY(-3px); }
    .other-card img { width:100%; height:220px; object-fit:cover; }
    .other-body { padding:18px 20px; }
    .other-body span { font-size:0.7rem; letter-spacing:0.12em; text-transform:uppercase; color:var(--br); font-weight:500; }
    .other-body h3 { font-family:var(--serif); font-size:1.35rem; font-weight:500; margin-top:4px; color:var(--ch-dark); }
    .cta-band { background:var(--ch-dark); color:#fff; padding:64px 0; text-align:center; }
    .cta-band h2 { font-family:var(--serif); font-size:clamp(1.9rem,3.4vw,2.6rem); font-weight:500; margin-bottom:14px; }
    .cta-band p { color:rgba(255,255,255,0.74); max-width:620px; margin:0 auto 26px; }
    .cta-band .btn-dark { background:var(--br); } .cta-band .btn-dark:hover { background:var(--br-light); }
    .cta-band .btn-line { border-color:rgba(255,255,255,0.4); color:#fff; } .cta-band .btn-line:hover { background:#fff; color:var(--ch-dark); }
    .site-footer { background:var(--ch-dark); color:rgba(255,255,255,0.7); padding:36px 0; border-top:1px solid rgba(255,255,255,0.08); font-size:0.82rem; }
    .footer-row { display:flex; flex-wrap:wrap; justify-content:space-between; gap:16px; }
    .footer-row a:hover { color:var(--br-light); }
    @media (max-width:920px) {
      
      .fact-grid { grid-template-columns:1fr 1fr; }
      .two-col, .gal-grid, .other-grid { grid-template-columns:1fr; }
      .gal-item img { height:260px; }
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
    <section class="proj-hero">
      <div class="container">
        <nav class="breadcrumbs" aria-label="Breadcrumb"><a href="/">Home</a> / <a href="/portfolio">Portfolio</a> / <span>$($proj.name)</span></nav>
        <span class="eyebrow">$($proj.category)</span>
        <h1>$($proj.name)</h1>
        <p class="lead">$(EscH $proj.lead)</p>
        <img src="$heroImg" alt="$plainName — Architectural Photography by The Fifth Wall" class="hero-banner" width="1180" height="620" fetchpriority="high">
      </div>
    </section>

    <section class="fact-bar" aria-label="Project Specifications">
      <div class="container fact-grid">
        <div><span class="fact-label">Location</span><strong class="fact-val">$($proj.location)</strong></div>
        <div><span class="fact-label">Discipline</span><strong class="fact-val">$($proj.category)</strong></div>
        <div><span class="fact-label">Commission Scope</span><strong class="fact-val">$($proj.scope)</strong></div>
        <div><span class="fact-label">Project Status</span><strong class="fact-val">$($proj.status)</strong></div>
      </div>
    </section>

    <section class="section">
      <div class="container two-col">
        <div class="narrative">
          <span class="eyebrow">Architectural Narrative</span>
          <h2 class="section-title">Spatial Brief &amp; Material Execution</h2>
$narrativeHtml
          <p style="margin-top:24px; font-size:0.92rem; color:var(--sg);">Related services: <a href="$($proj.relatedLink.href)" style="color:var(--br); text-decoration:underline;">$($proj.relatedLink.label)</a>$interiorLinkHtml &middot; <a href="$($proj.cityLink.href)" style="color:var(--br); text-decoration:underline;">$($proj.cityLink.label)</a></p>
        </div>
        <aside class="hi-box">
          <h3>Key Design Details</h3>
          <ul class="hi-list">
$highlightsHtml
          </ul>
          <div style="margin-top:24px; display:flex; flex-direction:column; gap:10px;">
            <a href="https://wa.me/923437761250?text=$wa" target="_blank" rel="noopener noreferrer" class="btn btn-dark" style="justify-content:center;">Discuss a Similar Project</a>
            <a href="/cost-estimator" class="btn btn-line" style="justify-content:center;">Estimate Construction Budget</a>
          </div>
        </aside>
      </div>
    </section>

    <section class="section alt">
      <div class="container">
        <span class="eyebrow">Photographic Documentation</span>
        <h2 class="section-title">Room-by-Room Gallery</h2>
        <div class="gal-grid">
$galleryHtml
        </div>
      </div>
    </section>

    <section class="section">
      <div class="container quote-box">
        <blockquote>&ldquo;$(EscH $proj.quote)&rdquo;</blockquote>
        <cite>&mdash; $(EscH $proj.quoteAuthor)</cite>
      </div>
    </section>

    <section class="section alt">
      <div class="container">
        <span class="eyebrow">Selected Works</span>
        <h2 class="section-title">Explore More Commissions</h2>
        <div class="other-grid">
$otherProjects
        </div>
      </div>
    </section>

    <section class="cta-band">
      <div class="container">
        <h2>Ready to Commission Your Own Space?</h2>
        <p>Visit our studio at 2nd Floor, Olympus Mall, F-11 Markaz, Islamabad, or connect directly with our principal architects on WhatsApp.</p>
        <div style="display:flex; flex-wrap:wrap; justify-content:center; gap:14px;">
          <a href="https://wa.me/923437761250?text=$wa" target="_blank" rel="noopener noreferrer" class="btn btn-dark">WhatsApp +92 343 776 1250</a>
          <a href="/cost-estimator" class="btn btn-line">Open Cost Estimator</a>
        </div>
      </div>
    </section>
  </main>

  <footer class="site-footer">
    <div class="container footer-row">
      <span>&copy; 2026 The Fifth Wall Architecture Studio &bull; 2nd Floor, Olympus Mall, F-11 Markaz, Islamabad, 44000 &bull; <a href="/privacy" style="color:inherit">Privacy</a></span>
      <span><a href="/">Home</a> &middot; <a href="/services">Services</a> &middot; <a href="/cost-estimator">Cost Estimator</a> &middot; <a href="/architects-islamabad">Islamabad</a> &middot; <a href="/architects-rawalpindi">Rawalpindi</a> &middot; <a href="/architects-lahore">Lahore</a></span>
    </div>
  </footer>
  <script src="/js/analytics.js" defer></script>
</body>
</html>
"@

  [System.IO.File]::WriteAllText((Join-Path $outDir "$($proj.slug).html"), $html, $utf8NoBom)
  Write-Output "Generated: projects/$($proj.slug).html"
}
