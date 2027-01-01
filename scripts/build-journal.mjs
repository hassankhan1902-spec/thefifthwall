// Builds the public journal pages from the Markdown articles in content/blog.
//
// Vercel runs this on every deploy (see "buildCommand" in vercel.json), so an
// article published from /admin gets its own /journal/<slug> page, a sitemap
// entry and a link on /blog without anyone running a script by hand.
//
// Local use: node scripts/build-journal.mjs   (Node 18+, no dependencies)

import { readFileSync, writeFileSync, readdirSync, mkdirSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const blogDir = join(root, 'content', 'blog');
const outDir = join(root, 'journal');
const SITE = 'https://thefifthwall.pk';

const esc = (s) => String(s ?? '')
  .replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;')
  .replace(/"/g, '&quot;').replace(/'/g, '&#39;');

// For text placed inside quotes in a JSON-LD <script> block.
const jsonStr = (s) => JSON.stringify(String(s ?? '').replace(/\s*\r?\n\s*/g, ' ')).slice(1, -1)
  .replace(/</g, '\\u003c');

const encodeMsg = (s) => encodeURIComponent(s)
  .replace(/[!'*]/g, (c) => '%' + c.charCodeAt(0).toString(16).toUpperCase());

// Only link to web pages, mail, phone numbers and paths on this site.
function safeUrl(url) {
  if (/^(https?:|mailto:|tel:|\/|#)/i.test(url)) return url;
  if (/^[a-z][a-z0-9+.-]*:/i.test(url)) return '#';
  return '/' + url.replace(/^(\.\.?\/)+/, '');
}

function inlineMd(s) {
  return esc(s)
    .replace(/!\[([^\]]*)\]\(([^)\s]+)[^)]*\)/g, (_, alt, url) => `<img src="${safeUrl(url)}" alt="${alt}" loading="lazy" style="max-width:100%;height:auto">`)
    .replace(/\[([^\]]+)\]\(([^)\s]+)[^)]*\)/g, (_, text, url) => `<a href="${safeUrl(url)}" style="text-decoration:underline">${text}</a>`)
    .replace(/\*\*(.+?)\*\*/g, '<strong>$1</strong>')
    .replace(/\*(.+?)\*/g, '<em>$1</em>')
    .replace(/`([^`]+)`/g, '<code>$1</code>');
}

const isTableDivider = (l) => /^\|(\s*:?-+:?\s*\|)+$/.test(l || '');
const tableCells = (l) => l.replace(/^\||\|$/g, '').split('|').map((c) => c.trim());

function mdToHtml(md) {
  const out = [];
  let list = null;
  const setList = (tag) => {
    if (list === tag) return;
    if (list) out.push(`</${list}>`);
    if (tag) out.push(`<${tag}>`);
    list = tag;
  };
  const lines = md.split(/\r?\n/).map((l) => l.trim());
  for (let i = 0; i < lines.length; i++) {
    const line = lines[i];
    let m;
    // Table: a "| a | b |" row followed by a "| --- | --- |" row.
    if (line.startsWith('|') && isTableDivider(lines[i + 1])) {
      setList(null);
      const head = tableCells(line);
      const rows = [];
      for (i += 2; i < lines.length && lines[i].startsWith('|'); i++) rows.push(tableCells(lines[i]));
      i--;
      out.push('<div class="table-wrap" tabindex="0" role="region" aria-label="Table"><table>',
        `<thead><tr>${head.map((c) => `<th scope="col">${inlineMd(c)}</th>`).join('')}</tr></thead>`,
        `<tbody>${rows.map((r) => `<tr>${r.map((c, n) => (n ? `<td>${inlineMd(c)}</td>` : `<th scope="row">${inlineMd(c)}</th>`)).join('')}</tr>`).join('\n')}</tbody>`,
        '</table></div>');
      continue;
    }
    if (!line) continue;
    if ((m = line.match(/^[*-] (.*)$/))) { setList('ul'); out.push(`<li>${inlineMd(m[1])}</li>`); continue; }
    if ((m = line.match(/^\d+\. (.*)$/))) { setList('ol'); out.push(`<li>${inlineMd(m[1])}</li>`); continue; }
    setList(null);
    if ((m = line.match(/^(#{1,6}) (.*)$/))) {
      const tag = m[1].length <= 2 ? 'h2' : 'h3';
      out.push(`<${tag}>${inlineMd(m[2])}</${tag}>`);
    } else if (line.startsWith('> ')) {
      out.push(`<blockquote>${inlineMd(line.slice(2))}</blockquote>`);
    } else {
      out.push(`<p>${inlineMd(line)}</p>`);
    }
  }
  setList(null);
  return out.join('\n') + '\n';
}

function scalar(v) {
  v = v.trim();
  if (v.startsWith('"') && v.endsWith('"') && v.length > 1) {
    try { return JSON.parse(v); } catch { return v.slice(1, -1); }
  }
  if (v.startsWith("'") && v.endsWith("'") && v.length > 1) return v.slice(1, -1).replace(/''/g, "'");
  return v;
}

// Reads the small part of YAML that the CMS writes: "key: value", nested "seo:"
// fields, "- item" lists and multi-line text blocks (| and >).
function parseArticle(raw) {
  const meta = { keywords: [] };
  const m = raw.replace(/^\uFEFF/, '').match(/^---\r?\n([\s\S]*?)\r?\n---(?:\r?\n([\s\S]*))?$/);
  if (!m) return { ...meta, body: raw };
  const lines = m[1].split(/\r?\n/);
  let listKey = null;
  for (let i = 0; i < lines.length; i++) {
    const item = lines[i].match(/^\s*-\s+(.+)$/);
    if (item) {
      if (listKey === 'keywords') meta.keywords.push(scalar(item[1]));
      continue;
    }
    const kv = lines[i].match(/^(\s*)([A-Za-z0-9_]+)\s*:(?:\s+(.*))?$/);
    if (!kv) continue;
    const [, indent, key, value = ''] = kv;
    listKey = value.trim() ? null : key;
    if (/^[|>][+-]?$/.test(value.trim())) {
      const block = [];
      while (i + 1 < lines.length && (!lines[i + 1].trim() || lines[i + 1].match(/^\s*/)[0].length > indent.length)) block.push(lines[++i].trim());
      meta[key] = block.join(' ').trim();
    } else if (value.trim() && key !== 'keywords') {
      meta[key] = scalar(value);
    }
  }
  return { ...meta, body: (m[2] || '').trim() };
}

function humanDate(d) {
  const dt = new Date(`${d}T00:00:00Z`);
  return isNaN(dt) ? d : dt.toLocaleDateString('en-US', { month: 'long', day: 'numeric', year: 'numeric', timeZone: 'UTC' });
}

const clip = (s) => (s.length > 160 ? s.slice(0, 157).trimEnd() + '...' : s);
const sitePath = (p) => (!p || /^(https?:)?\//.test(p) ? p || '' : `/${p}`);
const absolute = (p) => (p.startsWith('/') ? SITE + p : p);

function loadArticle(fileName) {
  const meta = parseArticle(readFileSync(join(blogDir, fileName), 'utf8'));
  if (!meta.title) throw new Error('it has no title');
  const slug = fileName.replace(/\.md$/, '').replace(/^\d{4}-\d{2}-\d{2}-/, '');
  if (!/^[\p{L}\p{N}_-]+$/u.test(slug)) throw new Error('its file name has spaces or symbols');
  const date = (String(meta.date || '').match(/^\d{4}-\d{2}-\d{2}/) || fileName.match(/^\d{4}-\d{2}-\d{2}/) || [])[0];
  if (!date) throw new Error('it has no valid publish date');

  const updatedDay = (String(meta.updated || '').match(/^\d{4}-\d{2}-\d{2}/) || [])[0];
  const updated = updatedDay && updatedDay > date ? updatedDay : date;

  const words = meta.body.split(/\s+/).filter(Boolean).length;
  const paragraphs = meta.body.split(/\r?\n/).filter((l) => l.trim() && !l.trim().startsWith('#'));
  const excerpt = meta.excerpt || clip(paragraphs.slice(0, 2).join(' ').replace(/[*`]/g, ''));
  const coverPath = sitePath(meta.cover_image);
  return {
    fileName, slug, date, excerpt, coverPath,
    url: `${SITE}/journal/${encodeURI(slug)}`,
    relUrl: `/journal/${encodeURI(slug)}`,
    title: meta.title,
    updated,
    humanUpdated: humanDate(updated),
    humanDate: humanDate(date),
    author: meta.author || 'The Fifth Wall Studio',
    category: meta.category || 'Architecture & Planning',
    coverAlt: meta.cover_alt || meta.title,
    ogImage: absolute(sitePath(meta.og_image) || coverPath || '/images/projects/house-923/house-923-exterior.jpg'),
    readTime: meta.read_time || `${Math.max(1, Math.ceil(words / 180))} min read`,
    seoTitle: meta.meta_title || `${meta.title} | The Fifth Wall`,
    seoDesc: clip(meta.meta_description || excerpt),
    keywords: meta.keywords.length ? meta.keywords.join(', ') : 'Islamabad architecture, Pakistan luxury homes, The Fifth Wall',
    bodyHtml: mdToHtml(meta.body),
  };
}

function renderPage(art, articles) {
  // The next three articles in the list, wrapping round, so every article is linked from others.
  const at = articles.indexOf(art);
  const relatedCards = [...articles.slice(at + 1), ...articles.slice(0, at)].slice(0, 3).map((a) => `          <a href="${a.relUrl}" class="related-card">
            <span class="related-cat">${esc(a.category)}</span>
            <h3>${esc(a.title)}</h3>
            <span class="related-meta">${esc(a.humanDate)} &bull; ${esc(a.readTime)}</span>
          </a>`).join('\n');

  const coverBlock = art.coverPath ? `        <figure class="article-cover">
          <img src="${esc(art.coverPath)}" alt="${esc(art.coverAlt)}" width="1200" height="675" fetchpriority="high">
        </figure>` : '';

  const waMsg = encodeMsg(`Hi, I just read your architectural monograph "${art.title}" on thefifthwall.pk and would like to discuss a project.`);

  return `<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>${esc(art.seoTitle)}</title>
  <meta name="description" content="${esc(art.seoDesc)}">
  <meta name="keywords" content="${esc(art.keywords)}">
  <meta name="author" content="${esc(art.author)}">
  <meta name="robots" content="index, follow, max-image-preview:large, max-snippet:-1, max-video-preview:-1">
  <meta name="geo.region" content="PK-IS">
  <meta name="geo.placename" content="Islamabad">
  <link rel="canonical" href="${art.url}">

  <!-- Open Graph / Twitter -->
  <meta property="og:type" content="article">
  <meta property="og:url" content="${art.url}">
  <meta property="og:site_name" content="The Fifth Wall Architecture Studio">
  <meta property="og:title" content="${esc(art.seoTitle)}">
  <meta property="og:description" content="${esc(art.seoDesc)}">
  <meta property="og:image" content="${art.ogImage}">
  <meta property="article:published_time" content="${art.date}">
  <meta property="article:section" content="${esc(art.category)}">
  <meta name="twitter:card" content="summary_large_image">
  <meta name="twitter:title" content="${esc(art.seoTitle)}">
  <meta name="twitter:description" content="${esc(art.seoDesc)}">
  <meta name="twitter:image" content="${art.ogImage}">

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
      { "@type": "ListItem", "position": 3, "name": "${jsonStr(art.title)}", "item": "${art.url}" }
    ]
  }
  </script>
  <script type="application/ld+json">
  {
    "@context": "https://schema.org",
    "@type": "BlogPosting",
    "mainEntityOfPage": {
      "@type": "WebPage",
      "@id": "${art.url}"
    },
    "headline": "${jsonStr(art.title)}",
    "description": "${jsonStr(art.seoDesc)}",
    "image": "${art.ogImage}",
    "datePublished": "${art.date}",
    "dateModified": "${art.updated}",
    "articleSection": "${jsonStr(art.category)}",
    "inLanguage": "en-PK",
    "author": {
      "@type": "Organization",
      "name": "${jsonStr(art.author)}",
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
    .article-body ul, .article-body ol { margin: 0 0 22px 22px; }
    .article-body a { color: var(--br); }
    .table-wrap { overflow-x: auto; margin: 0 0 22px; border: 1px solid var(--border); background: var(--pure-wh); }
    .article-body table { width: 100%; border-collapse: collapse; font-size: 0.94rem; line-height: 1.5; }
    .article-body th, .article-body td { padding: 11px 14px; text-align: left; vertical-align: top; border-bottom: 1px solid var(--border); min-width: 104px; }
    .article-body thead th { background: #F4F2ED; font-weight: 500; }
    .article-body tbody th { font-weight: 500; }
    .article-body tbody tr:last-child > * { border-bottom: 0; }
    .plan-links { margin-top: 44px; }
    .plan-links h2 { font-family: var(--serif); font-size: 1.7rem; font-weight: 500; color: var(--ch-dark); margin-bottom: 12px; }
    .plan-links ul { list-style: none; display: flex; flex-wrap: wrap; gap: 10px; }
    .plan-links a { display: inline-block; padding: 9px 16px; border: 1px solid var(--border); background: var(--pure-wh); font-size: 0.9rem; }
    .plan-links a:hover { border-color: var(--br); color: var(--br); }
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
      <a href="https://wa.me/923437761250?text=${waMsg}" target="_blank" rel="noopener noreferrer" class="btn-cta">Start a Project</a>
    </div>
  </header>

  <main>
    <article class="article-shell">
      <nav class="breadcrumbs" aria-label="Breadcrumb">
        <a href="/">Home</a>
        <span>/</span>
        <a href="/blog">Studio Journal</a>
        <span>/</span>
        <span>${esc(art.category)}</span>
      </nav>

      <div class="article-meta">
        <span class="cat-pill">${esc(art.category)}</span>
        <span>&bull;</span>
        <time datetime="${art.date}">${esc(art.humanDate)}</time>${art.updated > art.date ? `
        <span>&bull;</span>
        <span>Updated <time datetime="${art.updated}">${esc(art.humanUpdated)}</time></span>` : ''}
        <span>&bull;</span>
        <span>${esc(art.readTime)}</span>
        <span>&bull;</span>
        <span>By ${esc(art.author)}</span>
      </div>

      <h1 class="article-title">${esc(art.title)}</h1>
      <p class="article-excerpt">${esc(art.excerpt)}</p>

${coverBlock}

      <div class="article-body">
${art.bodyHtml}
      </div>

      <nav class="plan-links" aria-label="House design and city guides">
        <h2>House design and city guides</h2>
        <ul>
          <li><a href="/1-kanal-house-design-islamabad">1 Kanal house design</a></li>
          <li><a href="/10-marla-house-design-islamabad">10 Marla house design</a></li>
          <li><a href="/farmhouse-architects-islamabad">Farmhouse design</a></li>
          <li><a href="/interior-designer-islamabad">Interior designer in Islamabad</a></li>
          <li><a href="/architects-islamabad">Architects in Islamabad</a></li>
          <li><a href="/architects-rawalpindi">Architects in Rawalpindi</a></li>
          <li><a href="/architects-lahore">Architects for Lahore</a></li>
        </ul>
      </nav>

      <section class="article-cta-box" aria-label="Architectural Consultation">
        <h2>Planning an Architectural Build in Islamabad or Across Pakistan?</h2>
        <p>Speak directly with our principal architects for CDA/DHA permit planning, 1 Kanal &amp; 2 Kanal custom residence design, or turnkey interior execution.</p>
        <div class="cta-actions">
          <a href="https://wa.me/923437761250?text=${waMsg}" target="_blank" rel="noopener noreferrer" class="btn-cta">Discuss on WhatsApp</a>
          <a href="/cost-estimator" class="btn-outline">Estimate Construction Cost</a>
          <a href="/blog" class="btn-outline">Back to Studio Journal</a>
        </div>
      </section>
    </article>

    <section class="related-section" aria-label="Related Monographs">
      <div class="container">
        <h2 class="related-heading">More from The Fifth Wall Studio Journal</h2>
        <div class="related-grid">
${relatedCards}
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
          <a href="/privacy">Privacy</a>
        </div>
      </div>
      <div class="footer-copy">
        <span>&copy; 2026 The Fifth Wall Architecture Studio &bull; Islamabad, Pakistan</span>
        <span>WhatsApp: +92 343 776 1250 &bull; thefifthwall.pk@gmail.com</span>
      </div>
    </div>
  </footer>
  <script src="/js/analytics.js" defer></script>
</body>
</html>`;
}

// One bad article must not stop the whole site from deploying, so it is skipped
// with a warning in the build log.
const loaded = [];
for (const fileName of readdirSync(blogDir).filter((f) => f.endsWith('.md'))) {
  try {
    loaded.push(loadArticle(fileName));
  } catch (err) {
    console.warn(`WARNING: skipped content/blog/${fileName}: ${err.message}`);
  }
}
// Oldest first, so a new article can never take over an existing page's address.
loaded.sort((a, b) => a.date.localeCompare(b.date) || a.fileName.localeCompare(b.fileName));
const articles = [];
for (const art of loaded) {
  if (articles.some((a) => a.slug === art.slug)) {
    console.warn(`WARNING: skipped content/blog/${art.fileName}: another article already uses ${art.relUrl}`);
  } else {
    articles.push(art);
  }
}
if (!articles.length) throw new Error('No articles found in content/blog');
articles.sort((a, b) => b.date.localeCompare(a.date) || a.slug.localeCompare(b.slug));

mkdirSync(outDir, { recursive: true });
for (const art of articles) writeFileSync(join(outDir, `${art.slug}.html`), renderPage(art, articles));

// blog.html falls back to this list when the GitHub API is unavailable.
writeFileSync(join(blogDir, 'index.json'), JSON.stringify(articles.map((a) => a.fileName), null, 2) + '\n');

// Rewrite only the journal entries; every other sitemap entry is left as it is.
const sitemapFile = join(root, 'sitemap.xml');
const otherEntries = readFileSync(sitemapFile, 'utf8')
  .replace(/\s*<url>\s*<loc>[^<]*\/journal\/[^<]*<\/loc>[\s\S]*?<\/url>/g, '')
  .replace(/\s*<\/urlset>\s*$/, '');
const journalEntries = articles.map((a) => `  <url>
    <loc>${esc(a.url)}</loc>
    <lastmod>${a.updated}</lastmod>
    <changefreq>monthly</changefreq>
    <priority>0.8</priority>
  </url>`).join('\n');
writeFileSync(sitemapFile, `${otherEntries}\n${journalEntries}\n</urlset>`);

// Plain links on /blog, so search engines can reach every article.
const blogFile = join(root, 'blog.html');
const blogHtml = readFileSync(blogFile, 'utf8');
const markers = /(<!-- journal-links:start[^>]*-->)[\s\S]*?(\s*<!-- journal-links:end -->)/;
if (!markers.test(blogHtml)) throw new Error('blog.html is missing its journal-links markers');
const links = articles.map((a) => `\n              <li><a href="${a.relUrl}">${esc(a.title)}</a></li>`).join('');
writeFileSync(blogFile, blogHtml.replace(markers, (_, start, end) => start + links + end));

console.log(`Built ${articles.length} journal pages, sitemap.xml and the /blog links.`);
