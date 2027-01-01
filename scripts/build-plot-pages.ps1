# Generates high-intent plot-size & society SEO landing pages:
#   /1-kanal-house-design-islamabad
#   /10-marla-house-design-islamabad
#   /farmhouse-architects-islamabad

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)

function EscH([string]$s) { if (-not $s) { return "" }; return $s.Replace("&","&amp;").Replace("<","&lt;").Replace(">","&gt;").Replace('"',"&quot;") }
function EscJ([string]$s) { if (-not $s) { return "" }; return ($s -replace '\\','\\' -replace '"','\"') }

$plots = @(
  @{
    slug = "1-kanal-house-design-islamabad"
    shortName = "1 Kanal House Design"
    title = "1 Kanal House Design Islamabad | Architects | The Fifth Wall"
    desc = "Custom 1 Kanal (50x90) house design, CDA/DHA permits, luxury interiors & turnkey construction in Islamabad & Rawalpindi by F-11 Markaz studio The Fifth Wall."
    eyebrow = "50' × 90' · 4,500 Sqft Plot Specialists"
    h1 = "1 Kanal House Design &amp; Turnkey Construction in Islamabad"
    intro = "A 1 Kanal (50' × 90') plot is the signature residential footprint across Islamabad and Rawalpindi—big enough for dramatic double-height volumes, private courtyards, and five en-suite bedrooms, yet governed by strict CDA, DHA, and Bahria Town setback rules. From our F-11 Markaz studio, The Fifth Wall unifies architecture, structural engineering, permits, and luxury interiors under one roof."
    hero = "/images/projects/house-923/house-923-exterior.jpg"
    heroAlt = "House 923 — 1 Kanal modern residential architecture in Naval Anchorage Islamabad by The Fifth Wall"
    specs = @(
      @{ label = "Standard Plot Dimensions"; val = "50' × 90' (4,500 sqft / 500 sq yd)" },
      @{ label = "Typical Covered Area (2 Floors)"; val = "4,600 – 5,400 sqft (6,800+ sqft with Basement)" },
      @{ label = "Recommended Bedroom Count"; val = "5 to 6 En-Suite Bedrooms + Staff Quarters" },
      @{ label = "Permit Authorities Covered"; val = "CDA Sectors, DHA Phase 1–5, Bahria Town, Naval Anchorage" }
    )
    pillarsTitle = "What Makes a Great 1 Kanal Villa Layout in Islamabad"
    pillars = @(
      @{ title = "Passive Solar &amp; Cantilevered Shading"; body = "Islamabad summers punish unshaded west-facing glass. We orient family lounges and courtyards for crisp winter sunlight while using deep structural cantilevers and louvered brise-soleil to block harsh June heat." },
      @{ title = "Dual Kitchens &amp; Entertaining Flow"; body = "Every 1 Kanal plan separates formal entertaining (drawing, dining, and powder room near a soaring foyer) from everyday family living—pairing an open show kitchen with a ventilated heavy-cooking grease kitchen and service corridor." },
      @{ title = "Full-Footprint Basement Engineering"; body = "Where CDA or society byelaws permit, a well-waterproofed basement unlocks a home cinema, gym, sunken courtyard light-well, and formal entertainment suite without crowding your ground-floor lawn." },
      @{ title = "CDA, DHA &amp; Bahria Byelaw Precision"; body = "Front, rear, and side setbacks differ between CDA sectors (F-6, F-7, F-8, F-10, F-11, G-10, G-11, D-12), DHA Phase 2 &amp; Phase 5, Naval Anchorage, and Bahria Town Phase 7 &amp; 8. We design directly to your society's rulebook so map approval moves smoothly." },
      @{ title = "Integrated Interior &amp; Lighting Architecture"; body = "Because our architects and <a href=`"/interior-designer-islamabad`" style=`"color:var(--br); text-decoration:underline;`">interior designers</a> share one studio, slab drops, concealed HVAC ducts, shadow-gap joinery, marble slab book-matching, and warm 2700K architectural lighting are engineered before grey structure begins." },
      @{ title = "Itemized BOQ &amp; Turnkey Execution"; body = "No vague lump-sum quotes. Whether you hire us for complete design drawings or full turnkey construction in Islamabad and Rawalpindi, every material brand tier—from steel and MEP piping to travertine and walnut millwork—is specified upfront." }
    )
    societies = @("CDA Sectors (F-6, F-7, F-8, F-10, F-11, E-7, E-11, D-12, G-11)", "DHA Islamabad Phase 2 &amp; Phase 5", "Bahria Town Phase 7, Phase 8 &amp; Bahria Enclave", "Naval Anchorage Islamabad", "Gulberg Residencia", "B-17 Multi Gardens &amp; Faisal Hills", "Top City-1 &amp; Mumtaz City", "DHA Lahore &amp; Bahria Town Lahore (Design Commissions)")
    featuredProject = @{
      name = "House 923 &middot; Naval Anchorage, Islamabad"
      meta = "1 Kanal Contemporary Villa &middot; Architecture &amp; Turnkey Interiors"
      summary = "A completed Islamabad residence combining monolithic stone and warm timber facade planes, a double-height entry foyer, travertine master bath suites, custom walk-in wardrobes, and layered evening illumination."
      imgs = @(
        "/images/projects/house-923/house-923-exterior.jpg",
        "/images/projects/house-923/house-923-tv-lounge.jpg",
        "/images/projects/house-923/house-923-foyer.jpg",
        "/images/projects/house-923/house-923-master-bed.jpg"
      )
    }
    faqs = @(
      @{ q = "How much does it cost to build a 1 Kanal house in Islamabad?"; a = "An indicative turnkey 1 Kanal (50'×90') luxury house in Islamabad costs ~PKR 3.70 Crore without a basement (~5,400 sqft covered area at ~PKR 6,852/sqft, split ~48% grey structure / ~52% finishes) and ~PKR 4.95 Crore with a full basement (~7,200 sqft covered area) in a Modern Minimalist specification, scaling up to 1.35x for ornate Neo-Classic Luxury. Use our online Cost Estimator to model your exact finish tier." },
      @{ q = "How many bedrooms fit comfortably in a 1 Kanal (50x90) house plan?"; a = "Most luxury 1 Kanal residences in Islamabad accommodate 5 spacious en-suite bedrooms (typically 2 on the ground floor including a master or guest/parent suite, and 3 on the first floor with walk-in closets and a family lounge), plus separate rooftop or rear staff quarters." },
      @{ q = "Should I build a basement in a 1 Kanal house in CDA or DHA Islamabad?"; a = "A basement adds high-value living space for a home theatre, gym, or formal Majlis and stays naturally cooler in summer, provided soil testing, retaining wall structural design, and multi-layer membrane waterproofing are executed properly. It typically adds 25–35% to grey-structure time and budget." },
      @{ q = "What is included in your 1 Kanal architectural design package?"; a = "Our complete package includes 2D space-planning options, society/CDA submission drawings, 3D photorealistic exterior renders, full structural & seismic engineering drawings, MEP (electrical, plumbing, HVAC) layouts, and optional interior architecture & custom joinery details." }
    )
    articles = @("designing-1-kanal-luxury-residences-in-islamabad", "navigating-cda-building-byelaws-islamabad", "turnkey-contracting-vs-item-rate-grey-structure")
  },
  @{
    slug = "10-marla-house-design-islamabad"
    shortName = "10 Marla House Design"
    title = "10 Marla House Design Islamabad & Rawalpindi | Fifth Wall"
    desc = "Modern 10 Marla (35x70) house design, front elevations, DHA & Bahria Town map approvals, and turnkey construction in Islamabad & Rawalpindi."
    eyebrow = "35' × 70' · 2,450 Sqft Smart Luxury Homes"
    h1 = "10 Marla Modern House Design in Islamabad &amp; Rawalpindi"
    intro = "Designing a standout 10 Marla (35' × 70') home takes more architectural discipline than any larger plot: every square foot has to work hard so the house feels airy, sunlit, and genuinely luxurious rather than boxy. From our F-11 Markaz headquarters, we design and build modern 10 Marla homes across DHA, Bahria Town, CDA sectors, B-17, and Rawalpindi."
    hero = "/images/projects/osama-house/osama-house-staircase.jpg"
    heroAlt = "Sculptural modern residential staircase and double-height interior volume by The Fifth Wall"
    specs = @(
      @{ label = "Standard Plot Dimensions"; val = "35' × 70' or 30' × 75' (2,250 – 2,450 sqft)" },
      @{ label = "Typical Covered Area (2 Floors)"; val = "3,100 – 3,600 sqft (4,700+ sqft with Basement)" },
      @{ label = "Recommended Bedroom Count"; val = "4 to 5 En-Suite Bedrooms + Servant Quarter" },
      @{ label = "Top Twin-Cities Societies"; val = "Bahria Town Ph 7–8, DHA Ph 1–5, B-17, Top City, CDA Sectors" }
    )
    pillarsTitle = "How We Make a 10 Marla Home Feel Twice Its Size"
    pillars = @(
      @{ title = "Zero-Waste Circulation &amp; Open Sightlines"; body = "Instead of dark central hallways eating up 15% of your floorplate, we align the entry foyer, living lounge, and rear/side daylight court along clean visual axes so natural light reaches deep into the plan." },
      @{ title = "Sculptural Front Elevations (35-Foot Frontage)"; body = "On a 35-foot street frontage, clutter ruins proportion. We compose bold architectural volumes using travertine stone, textured micro-cement, warm timber soffits, and concealed linear facade lighting that ages gracefully." },
      @{ title = "Smart Double-Car Porch &amp; Setback Compliance"; body = "Fitting two SUVs comfortably while respecting Bahria Town Design Wing, DHA, RDA, or CDA front and rear setback rules requires crisp column placement and cantilevered upper-floor massing." },
      @{ title = "Practical Dual-Kitchen &amp; Storage Integration"; body = "Even on 10 Marla, we integrate a clean open island kitchen for daily family life alongside a closed spice/frying zone, plus full-height flush wardrobes and under-stair storage. See our <a href=`"/interior-designer-islamabad`" style=`"color:var(--br); text-decoration:underline;`">interior design work in Islamabad</a>." },
      @{ title = "Rooftop Terrace &amp; Solar-Ready Parapets"; body = "We treat the roof as usable living architecture—integrating a pergola terrace, concealed solar-panel framing that doesn't spoil your front elevation, and proper thermal insulation over top-floor bedrooms." },
      @{ title = "Turnkey Build or Complete Drawing Package"; body = "Choose design-only (floor plans, 3D elevation renders, society approval drawings, structural &amp; MEP sets) or full turnkey construction supervised by our Islamabad &amp; Rawalpindi site team." }
    )
    societies = @("Bahria Town Rawalpindi / Islamabad (Phase 1–8 &amp; Bahria Enclave)", "DHA Islamabad / Rawalpindi (Phase 1–5)", "CDA Sectors (I-8, G-11, G-13, G-14, D-12, E-11)", "B-17 Multi Gardens &amp; Faisal Town / Faisal Hills", "Top City-1, Mumtaz City &amp; University Town", "Park View City &amp; Gulberg Residencia", "Askari &amp; Chaklala Schemes Rawalpindi", "DHA Lahore &amp; Lake City Lahore (Design Commissions)")
    featuredProject = $null
    faqs = @(
      @{ q = "What is the covered area and construction cost of a 10 Marla house in Islamabad?"; a = "A double-storey 10 Marla (35'×70') house in Islamabad or Rawalpindi typically spans ~4,200 sqft without a basement (~PKR 2.85 Crore turnkey at ~PKR 6,786/sqft) and ~6,000 sqft with a full basement (~PKR 4.15 Crore turnkey) in a Modern Minimalist specification. Open our online Cost Estimator to toggle basement options and compare finish tiers." },
      @{ q = "Can a 10 Marla house comfortably fit 5 bedrooms?"; a = "Yes—our most popular 10 Marla layout places 2 en-suite bedrooms on the ground floor (ideal for parents or guests) alongside formal drawing, TV lounge, and kitchen, with 3 en-suite bedrooms and a terrace lounge on the first floor." },
      @{ q = "Do you handle Bahria Town Design Wing and DHA map approvals for 10 Marla plots?"; a = "Yes. We prepare compliant architectural, structural, and MEP submission sets tailored to Bahria Town, DHA, CDA, and RDA regulations so your construction permit clears smoothly." },
      @{ q = "Can you also design 5 Marla and 7 Marla modern houses?"; a = "Absolutely. We apply the exact same spatial efficiency, natural daylighting, and modern elevation discipline to 5 Marla (25'×50') and 7 Marla (30'×60') residences across the Twin Cities and Lahore." }
    )
    articles = @("navigating-cda-rda-dha-building-regulations-2026", "warm-architecture", "turnkey-contracting-vs-item-rate-grey-structure")
  },
  @{
    slug = "farmhouse-architects-islamabad"
    shortName = "Farmhouse & 2+ Kanal Estates"
    title = "Farmhouse & 2 Kanal Architects Islamabad | The Fifth Wall"
    desc = "Bespoke 2 Kanal, 4 Kanal & luxury farmhouse architects in Islamabad for Gulberg Greens, Chak Shahzad, Bani Gala & sloping contour plots."
    eyebrow = "2 Kanal · 4 Kanal · 8+ Kanal Estates &amp; Sloping Sites"
    h1 = "Luxury Farmhouse &amp; 2+ Kanal Estate Architects in Islamabad"
    intro = "Large-format estates and farmhouses in Gulberg Greens, Chak Shahzad, Bani Gala, Park Enclave, and Bahria Enclave demand master-planned architecture—where house, courtyard, pool pavilion, orchard landscape, and natural terrain act as one composition. The Fifth Wall designs and supervises bespoke 2 Kanal to 10+ Kanal estates across Islamabad and Punjab."
    hero = "/images/blog/warm-minimalism-cover.jpg"
    heroAlt = "Warm minimalist luxury farmhouse lounge opening onto a landscaped courtyard in Islamabad"
    specs = @(
      @{ label = "Estate Footprints"; val = "2 Kanal (9,000 sqft), 4 Kanal (18,000 sqft) to 10+ Kanal" },
      @{ label = "Site Conditions"; val = "Flat Agricultural/Society Plots &amp; Sloping Margalla Contour Sites" },
      @{ label = "Master-Plan Scope"; val = "Main Residence, Pool Pavilion, Majlis/Annex, Landscape &amp; Staff Block" },
      @{ label = "Prime Islamabad Enclaves"; val = "Gulberg Greens, Chak Shahzad, Bani Gala, E-7, F-6/F-7, Park Enclave" }
    )
    pillarsTitle = "Master-Planning a Farmhouse or 2+ Kanal Residence"
    pillars = @(
      @{ title = "Contour &amp; Sloping Plot Architecture"; body = "In Bani Gala, Bahria Enclave, E-7, and foothills zones, flattening a hillside wastes budget and destroys views. We step split-level floorplates with the natural topography, pairing engineered RCC retaining walls with panoramic terrace cantilevers." },
      @{ title = "Indoor-Outdoor Courtyard &amp; Pool Choreography"; body = "Rather than placing a monolithic box in the middle of a lawn, we wrap L- and U-shaped wings around sheltered courtyards, reflection pools, and sunken fire-pits that stay private and usable ten months a year." },
      @{ title = "Seismic Zone 2B/3 Structural Rigour"; body = "Long-span glazing, 14-foot ceiling heights, and dramatic roof overhangs in Islamabad's seismic zone require close collaboration between architect and senior structural engineer from the very first concept sketch." },
      @{ title = "Acoustic Privacy: Family Wing vs. Hosting Annex"; body = "Large Pakistani estates frequently host 30–80+ guests. We zone formal reception halls, guest suites, and outdoor dining pavilions cleanly apart from the family's private bedroom wing—linked by covered colonnades and discrete catering circulation." },
      @{ title = "Tactile Indigenous Stone &amp; Timber Palettes"; body = "Farmhouses look timeless when rooted in honest materials: hand-dressed local limestone, honed travertine, board-formed concrete, Burmese teak or American walnut millwork, and warm architectural bronze. Our <a href=`"/interior-designer-islamabad`" style=`"color:var(--br); text-decoration:underline;`">interior design team</a> carries the same palette indoors." },
      @{ title = "Gatehouse, Staff Quarters &amp; Off-Grid Readiness"; body = "Every estate master plan accounts for guardhouse security sightlines, covered multi-car garaging, generator/battery rooms, high-capacity solar arrays, borehole/rainwater harvesting, and landscape irrigation." }
    )
    societies = @("Gulberg Greens Islamabad (4, 5 &amp; 10 Kanal Farmhouses)", "Chak Shahzad &amp; Park Road Farmhouse Schemes", "Bani Gala &amp; Lake View Contour Estates", "CDA Sectors E-7, F-6, F-7 &amp; F-8 (2+ Kanal Residences)", "Park Enclave &amp; Bahria Enclave Islamabad", "DHA Islamabad Phase 2 &amp; Phase 5 (2 Kanal Sectors)", "Raiwind Road &amp; Bedian Road Farmhouses, Lahore", "Scenic Mountain &amp; Retreat Commissions (Murree, Nathia Gali, Swat)")
    featuredProject = $null
    faqs = @(
      @{ q = "Do you design farmhouses in Gulberg Greens and Chak Shahzad, Islamabad?"; a = "Yes. Gulberg Greens, Chak Shahzad, Bani Gala, and Park Enclave are core focus areas for our F-11 Markaz studio. We handle full site master planning, main villa architecture, pool/annex pavilions, landscape architecture, interior design, and on-site construction supervision." },
      @{ q = "How do you approach sloping or uneven contour plots in Islamabad?"; a = "We begin with a topographic contour survey and geotechnical soil investigation before sketching floor levels. Designing split-level terraces with the slope reduces massive cut-and-fill earthwork costs while unlocking dramatic valley and Margalla views." },
      @{ q = "How can I estimate the turnkey construction budget for a 2 Kanal or 4 Kanal estate?"; a = "As an indicative Modern Minimalist baseline, a 2 Kanal residence (~9,500 sqft without basement / ~13,500 sqft with basement) starts around PKR 6.60 Crore to PKR 9.40 Crore, while 4 Kanal+ bespoke farmhouses (~14,000 to 18,000+ sqft) start around PKR 14.50 Crore to PKR 18.50 Crore+. Use our online Cost Estimator to model finish multipliers before your discovery consultation." },
      @{ q = "Can you design a holiday home or hillside villa in Murree, Galiyat, or Swat?"; a = "Yes. Beyond Islamabad, Rawalpindi, and Lahore, we undertake bespoke mountain retreats, boutique hospitality, and commercial flagship commissions across northern Pakistan, including Swat and the Galiyat region." }
    )
    articles = @("seismic-zone-2b-3-engineering-in-islamabad", "monolithic-travertine-and-rift-cut-walnut", "warm-architecture")
  }
)

$journalTitles = @{}
Get-ChildItem (Join-Path $root "journal\*.html") | ForEach-Object {
  $c = [System.IO.File]::ReadAllText($_.FullName)
  if ($c -match '<h1 class="article-title">(.*?)</h1>') { $journalTitles[$_.BaseName] = $matches[1] }
}

foreach ($p in $plots) {
  $url = "https://thefifthwall.pk/$($p.slug)"
  $wa = [uri]::EscapeDataString("Hi, I'm planning a $($p.shortName) project and would like to book a consultation with The Fifth Wall.")

  $specsHtml = ($p.specs | ForEach-Object {
    "          <div class=`"spec-item`"><span class=`"spec-label`">$($_.label)</span><strong class=`"spec-val`">$($_.val)</strong></div>"
  }) -join "`n"

  $pillarsHtml = ($p.pillars | ForEach-Object {
    "          <article class=`"pillar-card`"><h3>$($_.title)</h3><p>$($_.body)</p></article>"
  }) -join "`n"

  $societiesHtml = ($p.societies | ForEach-Object { "            <li>$_</li>" }) -join "`n"

  $faqHtml = ($p.faqs | ForEach-Object {
    "          <details class=`"faq-item`"><summary>$(EscH $_.q)</summary><p>$(EscH $_.a)</p></details>"
  }) -join "`n"

  $faqLd = ($p.faqs | ForEach-Object {
    "      { `"@type`": `"Question`", `"name`": `"$(EscJ $_.q)`", `"acceptedAnswer`": { `"@type`": `"Answer`", `"text`": `"$(EscJ $_.a)`" } }"
  }) -join ",`n"

  $articleHtml = ($p.articles | Where-Object { $journalTitles.ContainsKey($_) } | ForEach-Object {
    "          <a href=`"/journal/$_`" class=`"link-card`"><span class=`"lc-label`">Studio Monograph</span><span class=`"lc-title`">$($journalTitles[$_])</span></a>"
  }) -join "`n"

  $otherPlots = ($plots | Where-Object { $_.slug -ne $p.slug } | ForEach-Object {
    "<a href=`"/$($_.slug)`">$($_.shortName)</a>"
  }) -join " &middot; "

  $showcaseSection = ""
  if ($p.featuredProject) {
    $fp = $p.featuredProject
    $thumbs = ($fp.imgs | ForEach-Object {
      "          <img src=`"$_`" alt=`"$($fp.name -replace '&middot;','-') — The Fifth Wall`" width=`"560`" height=`"380`" loading=`"lazy`" decoding=`"async`">"
    }) -join "`n"
    $showcaseSection = @"
    <section class="section">
      <div class="container">
        <span class="eyebrow">Built Case Study</span>
        <h2 class="section-title">$($fp.name)</h2>
        <p style="color:var(--br); font-size:0.82rem; letter-spacing:0.12em; text-transform:uppercase; margin-bottom:12px;">$($fp.meta)</p>
        <p style="max-width:760px; color:var(--sg); margin-bottom:20px;">$(EscH $fp.summary)</p>
        <p style="margin-bottom:28px;"><a href="/projects/house-923-naval-anchorage-islamabad" class="btn btn-line">Explore Full House 923 Case Study &rarr;</a></p>
        <div class="gallery-grid">
$thumbs
        </div>
      </div>
    </section>
"@
  }

  $fontUrl = "https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,400;0,500;0,600;1,400&family=Jost:wght@300;400;500;600&display=swap"

  $html = @"
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>$(EscH $p.title)</title>
  <meta name="description" content="$(EscH $p.desc)">
  <meta name="robots" content="index, follow, max-image-preview:large, max-snippet:-1, max-video-preview:-1">
  <meta name="geo.region" content="PK-IS">
  <meta name="geo.placename" content="F-11 Markaz, Islamabad">
  <link rel="canonical" href="$url">
  <meta property="og:type" content="website">
  <meta property="og:url" content="$url">
  <meta property="og:site_name" content="The Fifth Wall Architecture Studio">
  <meta property="og:title" content="$(EscH $p.title)">
  <meta property="og:description" content="$(EscH $p.desc)">
  <meta property="og:image" content="https://thefifthwall.pk$($p.hero)">
  <meta name="twitter:card" content="summary_large_image">
  <meta name="twitter:title" content="$(EscH $p.title)">
  <meta name="twitter:description" content="$(EscH $p.desc)">
  <meta name="twitter:image" content="https://thefifthwall.pk$($p.hero)">
  <link rel="icon" type="image/svg+xml" href="/images/favicons/favicon-pakistan.svg">
  <link rel="icon" type="image/png" sizes="32x32" href="/images/favicons/favicon-pakistan-32.png">
  <link rel="apple-touch-icon" sizes="180x180" href="/images/favicons/favicon-pakistan-180.png">
  <link rel="shortcut icon" href="/favicon.ico">
  <link rel="preload" as="image" href="$($p.hero)">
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
      { "@type": "ListItem", "position": 2, "name": "Services", "item": "https://thefifthwall.pk/services" },
      { "@type": "ListItem", "position": 3, "name": "$(EscJ $p.shortName)", "item": "$url" }
    ]
  }
  </script>
  <script type="application/ld+json">
  {
    "@context": "https://schema.org",
    "@type": "Service",
    "name": "$(EscJ $p.shortName) — Islamabad & Rawalpindi",
    "serviceType": "Residential Architecture, Interior Design & Turnkey Construction",
    "url": "$url",
    "areaServed": [
      { "@type": "City", "name": "Islamabad" },
      { "@type": "City", "name": "Rawalpindi" },
      { "@type": "City", "name": "Lahore" }
    ],
    "provider": {
      "@type": "HomeAndConstructionBusiness",
      "@id": "https://thefifthwall.pk/#studio",
      "name": "The Fifth Wall",
      "url": "https://thefifthwall.pk/",
      "telephone": "+923437761250",
      "address": {
        "@type": "PostalAddress",
        "streetAddress": "2nd Floor, Olympus Mall, F-11 Markaz",
        "addressLocality": "Islamabad",
        "addressRegion": "Islamabad Capital Territory",
        "postalCode": "44000",
        "addressCountry": "PK"
      }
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
    .hero { padding:60px 0 64px; }
    .hero-grid { display:grid; grid-template-columns:1.08fr 1fr; gap:52px; align-items:center; }
    .breadcrumbs { font-size:0.74rem; letter-spacing:0.08em; text-transform:uppercase; color:var(--sg-light); margin-bottom:18px; }
    .breadcrumbs a:hover { color:var(--br); }
    .eyebrow { display:inline-block; font-size:0.72rem; letter-spacing:0.18em; text-transform:uppercase; color:var(--br); font-weight:500; margin-bottom:14px; }
    h1 { font-family:var(--serif); font-size:clamp(2.2rem,4.4vw,3.4rem); font-weight:500; line-height:1.12; color:var(--ch-dark); margin-bottom:18px; }
    .lead { font-size:1.05rem; color:var(--sg); margin-bottom:28px; }
    .hero-actions { display:flex; flex-wrap:wrap; gap:12px; }
    .hero-media img { width:100%; height:450px; object-fit:cover; border:1px solid var(--border); }
    .spec-strip { background:var(--ch-dark); color:#fff; padding:28px 0; }
    .spec-grid { display:grid; grid-template-columns:repeat(4,1fr); gap:24px; }
    .spec-label { display:block; font-size:0.68rem; letter-spacing:0.14em; text-transform:uppercase; color:var(--br-light); margin-bottom:4px; }
    .spec-val { font-size:0.95rem; font-weight:400; color:rgba(255,255,255,0.92); }
    .section { padding:72px 0; border-top:1px solid var(--border); }
    .section.alt { background:#F4F3F0; }
    .section-title { font-family:var(--serif); font-size:clamp(1.9rem,3.4vw,2.6rem); font-weight:500; line-height:1.2; color:var(--ch-dark); margin-bottom:26px; }
    .pillar-grid { display:grid; grid-template-columns:repeat(3,1fr); gap:22px; }
    .pillar-card { background:var(--wh); border:1px solid var(--border); padding:26px; }
    .pillar-card h3 { font-family:var(--serif); font-size:1.35rem; font-weight:500; margin-bottom:10px; color:var(--ch-dark); }
    .pillar-card p { font-size:0.93rem; color:var(--sg); }
    .two-col { display:grid; grid-template-columns:1fr 1fr; gap:48px; }
    .area-list { list-style:none; display:grid; grid-template-columns:1fr; gap:10px; }
    .area-list li { padding:11px 16px; background:var(--wh); border:1px solid var(--border); font-size:0.93rem; }
    .gallery-grid { display:grid; grid-template-columns:repeat(2,1fr); gap:18px; }
    .gallery-grid img { width:100%; height:290px; object-fit:cover; border:1px solid var(--border); }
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
    .cta-band p { color:rgba(255,255,255,0.74); max-width:640px; margin:0 auto 26px; }
    .cta-band .btn-dark { background:var(--br); } .cta-band .btn-dark:hover { background:var(--br-light); }
    .cta-band .btn-line { border-color:rgba(255,255,255,0.4); color:#fff; } .cta-band .btn-line:hover { background:#fff; color:var(--ch-dark); }
    .site-footer { background:var(--ch-dark); color:rgba(255,255,255,0.7); padding:36px 0; border-top:1px solid rgba(255,255,255,0.08); font-size:0.82rem; }
    .footer-row { display:flex; flex-wrap:wrap; justify-content:space-between; gap:16px; }
    .footer-row a:hover { color:var(--br-light); }
    @media (max-width:920px) {
      
      .hero-grid, .two-col { grid-template-columns:1fr; gap:32px; }
      .spec-grid { grid-template-columns:1fr 1fr; }
      .pillar-grid, .link-grid, .gallery-grid { grid-template-columns:1fr; }
      .hero-media img { height:300px; }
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
          <nav class="breadcrumbs" aria-label="Breadcrumb"><a href="/">Home</a> / <a href="/services">Services</a> / <span>$($p.shortName)</span></nav>
          <span class="eyebrow">$($p.eyebrow)</span>
          <h1>$($p.h1)</h1>
          <p class="lead">$(EscH $p.intro)</p>
          <div class="hero-actions">
            <a href="/cost-estimator" class="btn btn-dark">Calculate Turnkey Budget &rarr;</a>
            <a href="https://wa.me/923437761250?text=$wa" target="_blank" rel="noopener noreferrer" class="btn btn-line">Consult on WhatsApp</a>
          </div>
        </div>
        <div class="hero-media"><img src="$($p.hero)" alt="$(EscH $p.heroAlt)" width="1000" height="732" fetchpriority="high"></div>
      </div>
    </section>

    <section class="spec-strip" aria-label="Plot Specifications">
      <div class="container spec-grid">
$specsHtml
      </div>
    </section>

    <section class="section">
      <div class="container">
        <span class="eyebrow">Architectural Methodology</span>
        <h2 class="section-title">$($p.pillarsTitle)</h2>
        <div class="pillar-grid">
$pillarsHtml
        </div>
      </div>
    </section>

$showcaseSection
    <section class="section alt">
      <div class="container two-col">
        <div>
          <span class="eyebrow">Sectors &amp; Housing Societies</span>
          <h2 class="section-title">Where We Design &amp; Build</h2>
          <ul class="area-list">
$societiesHtml
          </ul>
        </div>
        <div>
          <span class="eyebrow">Common Questions</span>
          <h2 class="section-title">$($p.shortName) FAQs</h2>
$faqHtml
        </div>
      </div>
    </section>

    <section class="section">
      <div class="container">
        <span class="eyebrow">Related Studio Monographs</span>
        <h2 class="section-title">Technical Guides for Homeowners</h2>
        <div class="link-grid">
$articleHtml
        </div>
        <p style="margin-top:28px; font-size:0.9rem; color:var(--sg);">Explore other plot typologies: $otherPlots &middot; <a href="/architects-islamabad" style="color:var(--br);">Architects in Islamabad</a> &middot; <a href="/architects-rawalpindi" style="color:var(--br);">Architects in Rawalpindi</a> &middot; <a href="/architects-lahore" style="color:var(--br);">Architects in Lahore</a></p>
      </div>
    </section>

    <section class="cta-band">
      <div class="container">
        <h2>Have a Plot in Islamabad, Rawalpindi, or Lahore?</h2>
        <p>Visit our studio at 2nd Floor, Olympus Mall, F-11 Markaz, Islamabad, or send us your plot dimensions and society name on WhatsApp for a complimentary 30-minute discovery session.</p>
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
      <span><a href="/10-marla-house-design-islamabad">10 Marla</a> &middot; <a href="/1-kanal-house-design-islamabad">1 Kanal</a> &middot; <a href="/farmhouse-architects-islamabad">Farmhouses</a> &middot; <a href="/architects-islamabad">Islamabad</a> &middot; <a href="/architects-rawalpindi">Rawalpindi</a> &middot; <a href="/architects-lahore">Lahore</a></span>
    </div>
  </footer>
  <script src="/js/analytics.js" defer></script>
</body>
</html>
"@

  [System.IO.File]::WriteAllText((Join-Path $root "$($p.slug).html"), $html, $utf8NoBom)
  Write-Output "Generated: $($p.slug).html"
}
