// Server-rendered blog post.
//
// /blog/:slug used to be an empty shell that fetched the post in the browser.
// Google can usually cope with that; the AI crawlers (GPTBot, ClaudeBot,
// PerplexityBot, CCBot) and link-preview scrapers cannot — none of them run
// JavaScript, so every post looked blank to them. This function fetches the post
// server-side and ships real HTML: title, description, Open Graph, JSON-LD, and
// the article text itself.
//
// Posts come from data/posts.json, which ships with the site, so this never
// depends on a database being awake. Only published posts are in that file; an
// unknown slug falls back to the browser-rendered shell.

import { marked } from 'marked';
import { SITE, AUTHOR, postBySlug, otherPosts, englishPosts, inLang, blogPath, postPath, escapeHtml } from './_site.js';

const chrome = {
  head: `<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<!-- Google Tag Manager -->
<script>(function(w,d,s,l,i){w[l]=w[l]||[];w[l].push({'gtm.start':
new Date().getTime(),event:'gtm.js'});var f=d.getElementsByTagName(s)[0],
j=d.createElement(s),dl=l!='dataLayer'?'&l='+l:'';j.async=true;j.src=
'https://www.googletagmanager.com/gtm.js?id='+i+dl;f.parentNode.insertBefore(j,f);
})(window,document,'script','dataLayer','GTM-N3FBDCFQ');</script>
<!-- End Google Tag Manager -->
<link rel="icon" href="/images/icon.png">
<link rel="apple-touch-icon" href="/images/icon.png">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Archivo:ital,wdth,wght@0,62..125,100..900;1,62..125,100..900&family=Newsreader:ital,opsz,wght@0,6..72,300..700;1,6..72,300..700&display=swap">
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Noto+Sans+Balinese:wght@500&display=swap&text=%E1%AC%A4%E1%AD%80%E1%AC%A6%E1%AC%B6%E1%AC%AF%E1%AC%B6%E1%AC%AD%E1%AC%AF%E1%AC%A6%E1%AD%84">
<link rel="stylesheet" href="/style.css">
<script>
// Pick the theme before first paint so the page never flashes the wrong one.
(function () {
  var t;
  try { t = localStorage.getItem('theme'); } catch (e) { t = null; }
  if (t !== 'light' && t !== 'dark') {
    t = window.matchMedia && window.matchMedia('(prefers-color-scheme: light)').matches ? 'light' : 'dark';
  }
  document.documentElement.setAttribute('data-theme', t);
})();
</script>`,

  nav: (switcher = '', blogHref = '/blog') => `<!-- Google Tag Manager (noscript) -->
<noscript><iframe src="https://www.googletagmanager.com/ns.html?id=GTM-N3FBDCFQ"
height="0" width="0" style="display:none;visibility:hidden"></iframe></noscript>
<!-- End Google Tag Manager (noscript) -->

<a class="skip" href="#main">Skip to content</a>
<header class="nav">
  <div class="nav-inner">
    <a class="nav-name" href="/">
      <img class="nav-avatar" src="/images/avatar.png" alt="" width="30" height="30">
      Doni Wirawan
    </a>
    <nav class="nav-links" id="nav-links" aria-label="Main">
      <a href="/#apps">Apps</a>
      <a href="/#work">Work</a>
      <a href="/#cycling">Cycling</a>
      <a href="${blogHref}">Blog</a>
      <a href="/#about">About</a>
      <a href="/#connect">Connect</a>
    </nav>
    <div class="nav-actions">
${switcher}      <button class="theme-toggle" type="button" aria-label="Switch theme">
        <svg class="to-light" viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="12" r="4"/><path d="M12 2v2M12 20v2M4.9 4.9l1.4 1.4M17.7 17.7l1.4 1.4M2 12h2M20 12h2M4.9 19.1l1.4-1.4M17.7 6.3l1.4-1.4"/></svg>
        <svg class="to-dark" viewBox="0 0 24 24" aria-hidden="true"><path d="M21 12.8A9 9 0 1 1 11.2 3a7 7 0 0 0 9.8 9.8z"/></svg>
      </button>
      <button class="nav-toggle" type="button" aria-label="Menu" aria-expanded="false" aria-controls="nav-links">
        <svg class="open" viewBox="0 0 24 24" aria-hidden="true"><path d="M4 7h16M4 12h16M4 17h16"/></svg>
        <svg class="close" viewBox="0 0 24 24" aria-hidden="true"><path d="M6 6l12 12M18 6L6 18"/></svg>
      </button>
    </div>
  </div>
</header>`,

  footer: (blogHref = '/blog') => `<footer class="footer">
  <div class="wrap">
    <p class="footer-mark display" aria-hidden="true">Doni Wirawan</p>
    <p class="aksara" lang="ban" aria-hidden="true">ᬤᭀᬦᬶ​ᬯᬶᬭᬯᬦ᭄</p>
    <div class="footer-row">
      <p>© <span id="yr">2026</span> Doni Wirawan</p>
      <nav class="footer-links" aria-label="Footer">
        <a href="/">Home</a>
        <a href="${blogHref}">Blog</a>
        <a href="/terms">Terms</a>
        <a href="/privacy">Privacy</a>
        <a href="https://github.com/doniwirawan" target="_blank" rel="noopener">GitHub</a>
        <a href="https://www.linkedin.com/in/doniwirawan/" target="_blank" rel="noopener">LinkedIn</a>
        <a href="https://ko-fi.com/doniwirawan" target="_blank" rel="noopener">Ko-fi</a>
        <a href="https://www.hostinger.com?REFERRALCODE=I5ZDONIWIPN8" target="_blank" rel="sponsored noopener">Hostinger (referral)</a>
      </nav>
    </div>
  </div>
</footer>

<script>document.getElementById('yr').textContent = new Date().getFullYear();</script>
<script defer src="/_vercel/insights/script.js"></script>
<script src="/js/nav.js"></script>
<script src="/js/config.js"></script>
<script defer src="/js/views.js"></script>
<script defer src="/js/tables.js"></script>`,
};

// The few words around a post, in the language of the post.
const UI = {
  id: { next: 'Baca selanjutnya', all: '← Semua artikel', locale: 'id-ID' },
  en: { next: 'Read next', all: '← All posts', locale: 'en-GB' },
};
const ui = (lang) => UI[lang] || UI.en;

// EN | ID. Only on posts that exist in both languages.
const langSwitch = (slug, lang) => {
  const link = (code, href, label) =>
    `<a href="${href}" hreflang="${code}" lang="${code}" data-lang="${code}" aria-label="${label}"${code === lang ? ' aria-current="true"' : ''}>${code.toUpperCase()}</a>`;
  return `      <div class="lang-switch" role="group" aria-label="Bahasa / Language">
        ${link('en', `/blog/${escapeHtml(slug)}`, 'English')}
        ${link('id', `/id/blog/${escapeHtml(slug)}`, 'Bahasa Indonesia')}
      </div>
`;
};

const page = ({ title, head = '', body, lang = 'en', switcher = '', blogHref = '/blog' }) => `<!DOCTYPE html>
<html lang="${escapeHtml(lang)}"${switcher ? ' data-lang-page' : ''}>
<head>
${chrome.head}
<title>${escapeHtml(title)}</title>
${head}
</head>
<body>
${chrome.nav(switcher, blogHref)}

<main id="main" class="doc">
${body}
  <p class="back-link"><a href="${blogHref}">${ui(lang).all}</a></p>
</main>

${chrome.footer(blogHref)}
</body>
</html>`;

// What the site did before this function existed: render in the browser. Kept
// for addresses this function has no post for. Nothing here is worth indexing,
// so it says so.
const shell = () => page({
  title: 'Blog — Doni Wirawan',
  head: `<meta name="robots" content="noindex">`,
  body: `  <article id="post"><p class="prose">Loading…</p></article>`,
}).replace('</body>', `<script src="/js/config.js"></script>
<script type="module" src="/js/post.js"></script>
</body>`);

const fmt = (d, lang) => new Date(d).toLocaleDateString(ui(lang).locale, {
  day: 'numeric', month: 'long', year: 'numeric',
});

// Three other posts to read next. Mirrors the card markup the blog index builds,
// so both pages share the same styles.
function renderRecs(recs, lang) {
  if (!recs.length) return '';

  const cards = recs.map((rec) => `
      <a class="post-card" href="${postPath(rec)}">
        <div class="frame"><img class="post-cover" src="${escapeHtml(rec.cover_url || '/images/icon.png')}" alt="" width="1200" height="800" loading="lazy"></div>
        <div class="post-card-text">
          <h3>${escapeHtml(rec.title)}</h3>
          <p class="post-date">${rec.published_at ? escapeHtml(fmt(rec.published_at, lang)) : ''}</p>
          ${rec.excerpt ? `<p class="post-excerpt">${escapeHtml(rec.excerpt)}</p>` : ''}
        </div>
      </a>`).join('');

  return `
  <section class="post-recs">
    <h2>${ui(lang).next}</h2>
    <div class="posts-grid">${cards}
    </div>
  </section>`;
}

// A post that ends in an "## FAQ" section gets its questions marked up as
// questions. Google can show them, and the answer engines — which quote a
// paragraph and cite it — have an unambiguous question to match against instead
// of a heading they have to guess the shape of.
function faqEntities(md) {
  const lines = (md || '').split('\n');
  const start = lines.findIndex((l) => /^##\s+FAQ\s*$/i.test(l));
  if (start === -1) return null;

  const items = [];
  for (let i = start + 1; i < lines.length && !/^##\s/.test(lines[i]); i++) {
    const heading = lines[i].match(/^###\s+(.+)/);
    if (!heading) continue;

    const answer = [];
    for (let j = i + 1; j < lines.length && !/^#{2,3}\s/.test(lines[j]); j++) {
      answer.push(lines[j]);
    }
    const text = answer.join('\n').trim();
    if (!text) continue;

    items.push({
      '@type': 'Question',
      name: heading[1].trim(),
      acceptedAnswer: { '@type': 'Answer', text: marked.parse(text) },
    });
  }

  return items.length ? items : null;
}

function render(post, slug, recs = []) {
  const url = SITE + postPath(post);
  const both = Boolean(englishPosts()[slug]);
  const indonesian = `/id/blog/${slug}`;
  const title = `${post.title} — ${AUTHOR}`;
  const cover = post.cover_url || '';

  // Mirrors the browser renderer: when the cover was lifted from the body's first
  // image, showing it as a hero as well would print the same picture twice.
  const bodyFirstImage = (() => {
    const md = (post.body || '').match(/!\[[^\]]*\]\(([^)\s]+)/);
    if (md) return md[1];
    const html = (post.body || '').match(/<img[^>]+src=["']([^"']+)["']/i);
    return html ? html[1] : null;
  })();
  const heroIsDuplicate = cover && bodyFirstImage &&
    cover.split('?')[0] === bodyFirstImage.split('?')[0];

  // The body is written by the site owner alone (RLS lets nobody else near it),
  // so this is the author's own markdown — rendered, not sanitised, the same way
  // any static site generator treats its source.
  // In an Indonesian post, links to other posts go to their Indonesian version too.
  const article = marked.parse(post.body || '').replace(
    /href="\/blog\/([^"#?]+)/g,
    (m, s) => (post.lang === 'id' && englishPosts()[s] ? `href="/id/blog/${s}` : m),
  );

  // The covers are SVG, which browsers render happily but no social crawler
  // will: X, Facebook, LinkedIn and WhatsApp all need a raster, and fall back to
  // showing the alt text. Every cover-*.svg has a 1200x630 PNG twin beside it.
  const social = cover.endsWith('.svg') ? cover.replace(/\.svg$/, '.png') : cover;

  const lang = post.lang || 'en';
  // Words, not characters: what schema.org means by wordCount, and what a
  // reading-time estimate is built from.
  const wordCount = (post.body || '').replace(/[#*_>`\[\]()|-]/g, ' ')
    .split(/\s+/).filter(Boolean).length;

  const ld = {
    '@context': 'https://schema.org',
    '@type': 'BlogPosting',
    headline: post.title,
    description: post.excerpt || undefined,
    image: social || undefined,
    datePublished: post.published_at || undefined,
    dateModified: post.updated_at || post.published_at || undefined,
    author: { '@type': 'Person', name: AUTHOR, url: SITE },
    publisher: { '@type': 'Person', name: AUTHOR, url: SITE },
    mainEntityOfPage: { '@type': 'WebPage', '@id': url },
    inLanguage: lang,
    translationOfWork: post.translated ? { '@id': SITE + indonesian } : undefined,
    wordCount,
    isPartOf: { '@type': 'Blog', '@id': `${SITE}${blogPath(lang)}`, name: `${AUTHOR} — Blog` },
  };

  // Where this page sits, so search results can show the path rather than a
  // bare URL.
  const breadcrumbs = {
    '@context': 'https://schema.org',
    '@type': 'BreadcrumbList',
    itemListElement: [
      { '@type': 'ListItem', position: 1, name: 'Home', item: `${SITE}/` },
      { '@type': 'ListItem', position: 2, name: 'Blog', item: `${SITE}${blogPath(lang)}` },
      { '@type': 'ListItem', position: 3, name: post.title, item: url },
    ],
  };

  const faq = faqEntities(post.body);

  const head = [
    post.excerpt ? `<meta name="description" content="${escapeHtml(post.excerpt)}">` : '',
    // A post that ran somewhere else first should credit that copy as the original.
    `<link rel="canonical" href="${escapeHtml(post.canonical_url || url)}">`,
    ...(both ? [
      `<link rel="alternate" hreflang="en" href="${SITE}/blog/${escapeHtml(slug)}">`,
      `<link rel="alternate" hreflang="id" href="${SITE}${escapeHtml(indonesian)}">`,
      `<link rel="alternate" hreflang="x-default" href="${SITE}/blog/${escapeHtml(slug)}">`,
    ] : []),
    `<meta name="author" content="${escapeHtml(AUTHOR)}">`,
    `<meta property="og:type" content="article">`,
    `<meta property="og:site_name" content="${escapeHtml(AUTHOR)}">`,
    `<meta property="og:locale" content="${lang === 'id' ? 'id_ID' : 'en_US'}">`,
    `<meta property="og:title" content="${escapeHtml(post.title)}">`,
    post.excerpt ? `<meta property="og:description" content="${escapeHtml(post.excerpt)}">` : '',
    `<meta property="og:url" content="${escapeHtml(url)}">`,
    cover ? `<meta property="og:image" content="${escapeHtml(social)}">` : '',
    cover ? `<meta property="og:image:alt" content="${escapeHtml(post.title)}">` : '',
    cover ? `<meta property="og:image:width" content="1200">` : '',
    cover ? `<meta property="og:image:height" content="800">` : '',
    `<meta property="article:author" content="${escapeHtml(SITE)}/">`,
    post.published_at ? `<meta property="article:published_time" content="${escapeHtml(post.published_at)}">` : '',
    post.updated_at ? `<meta property="article:modified_time" content="${escapeHtml(post.updated_at)}">` : '',
    `<meta name="twitter:card" content="${cover ? 'summary_large_image' : 'summary'}">`,
    `<meta name="twitter:title" content="${escapeHtml(post.title)}">`,
    post.excerpt ? `<meta name="twitter:description" content="${escapeHtml(post.excerpt)}">` : '',
    cover ? `<meta name="twitter:image" content="${escapeHtml(social)}">` : '',
    cover ? `<meta name="twitter:image:alt" content="${escapeHtml(post.title)}">` : '',
    `<script type="application/ld+json">${JSON.stringify(ld)}</script>`,
    `<script type="application/ld+json">${JSON.stringify(breadcrumbs)}</script>`,
    faq ? `<script type="application/ld+json">${JSON.stringify({
      '@context': 'https://schema.org',
      '@type': 'FAQPage',
      inLanguage: lang,
      mainEntity: faq,
    })}</script>` : '',
  ].filter(Boolean).join('\n');

  const origin = post.canonical_url
    ? `<p class="post-origin">Originally published on ${escapeHtml(post.source || 'another site')}. <a href="${escapeHtml(post.canonical_url)}" target="_blank" rel="noopener">Read it there</a>.</p>`
    : '';

  const body = `  <article id="post">
    <h1>${escapeHtml(post.title)}</h1>
    <p class="meta">${post.published_at ? escapeHtml(fmt(post.published_at, lang)) : ''}</p>
    ${cover && !heroIsDuplicate ? `<img class="post-hero" src="${escapeHtml(cover)}" alt="" width="1200" height="800" fetchpriority="high">` : ''}
    <div class="post-body">${article}</div>
    ${origin}
    ${post.translated
    ? `<p class="post-note">I published this in Indonesian first and used AI to translate it into English. <a href="${escapeHtml(indonesian)}" hreflang="id" data-lang="id">Read the Indonesian version</a>.</p>`
    : `<p class="post-note">How this was written: the thinking, the opinions and the first
    draft are mine. I use AI to tighten the English afterwards — it is my third language,
    and it helps me say what I actually meant.</p>`}
  </article>${renderRecs(recs, lang)}`;

  return page({
    title, head, body, lang,
    switcher: both ? langSwitch(slug, lang) : '',
    blogHref: blogPath(lang),
  });
}

export default async function handler(req, res) {
  const slug = String(req.query?.slug || '').replace(/\/$/, '');
  const wants = req.query?.lang === 'id' ? 'id' : 'en';
  res.setHeader('Content-Type', 'text/html; charset=utf-8');

  if (!slug) {
    res.setHeader('Location', '/blog');
    return res.status(302).end();
  }

  try {
    const post = postBySlug(slug);

    // No published post at this address.
    if (!post) {
      res.setHeader('Cache-Control', 'no-store');
      return res.status(200).send(shell());
    }

    const shown = inLang(post, wants);

    // Only exists in the other language, so send the reader to that address.
    if ((shown.lang || 'en') !== wants) {
      res.setHeader('Location', postPath(shown));
      return res.status(302).end();
    }

    const recs = otherPosts(slug).map((p) => inLang(p, shown.lang));
    res.setHeader('Cache-Control', 's-maxage=300, stale-while-revalidate=86400');
    return res.status(200).send(render(shown, slug, recs));
  } catch (err) {
    // The posts file could not be read. Degrade to what the site did before:
    // let the browser try. Never cache a failure.
    console.error(err);
    res.setHeader('Cache-Control', 'no-store');
    return res.status(200).send(shell());
  }
}
