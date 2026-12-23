// The list comes from data/posts-index.json, written when a post is published.
// It carries no bodies, so this page stays small.
// Used by /blog (English) and /id/blog; the page's own language picks the version shown.
const EN = document.documentElement.lang === 'en';
const T = EN
  ? { fail: 'Could not load posts right now. Try reloading the page.', none: 'No posts yet.' }
  : { fail: 'Artikel belum bisa dimuat. Coba muat ulang halamannya.', none: 'Belum ada artikel.' };
const list = document.getElementById('posts');

const fmt = (d) => new Date(d).toLocaleDateString(EN ? 'en-GB' : 'id-ID', {
  day: 'numeric', month: 'long', year: 'numeric'
});

let data = null;
let error = null;
try {
  const r = await fetch('/data/posts-index.json');
  if (!r.ok) throw new Error(`posts-index: ${r.status}`);
  data = await r.json();
} catch (err) {
  error = err;
}

list.removeAttribute('aria-busy');
if (error) {
  list.innerHTML = `<p class="state-msg">${T.fail}</p>`;
  console.error(error);
} else if (!data.length) {
  list.innerHTML = `<p class="state-msg">${T.none}</p>`;
} else {
  list.replaceChildren(...data.map((row) => {
    const translated = EN && row.en;
    const post = translated ? { ...row, ...row.en } : row;
    const card = document.createElement('a');
    card.className = 'post-card';
    card.href = (post.lang === 'id' && !translated ? '/id/blog/' : '/blog/') + post.slug;

    // Every card carries an image. Fall back to the site mark if a post has no
    // cover, or if the cover URL is dead — a broken image would wreck the grid.
    const cover = document.createElement('img');
    cover.className = 'post-cover';
    cover.src = post.cover_url || '/images/icon.png';
    cover.alt = '';
    cover.width = 1200;
    cover.height = 800;
    cover.loading = 'lazy';
    cover.onerror = () => { cover.onerror = null; cover.src = '/images/icon.png'; };
    const frame = document.createElement('div');
    frame.className = 'frame';
    frame.append(cover);
    card.append(frame);

    const text = document.createElement('div');
    text.className = 'post-card-text';

    const h3 = document.createElement('h3');
    h3.textContent = post.title;

    if (post.source) {
      const tag = document.createElement('span');
      tag.className = 'app-tag';
      tag.textContent = post.source;
      h3.append(tag);
    }

    // A post that was only ever written in English, in the Indonesian list.
    if (!EN && post.lang === 'en') {
      const tag = document.createElement('span');
      tag.className = 'app-tag';
      tag.textContent = 'English';
      h3.append(tag);
    }

    const meta = document.createElement('p');
    meta.className = 'post-date';
    meta.textContent = post.published_at ? fmt(post.published_at) : '';

    text.append(h3, meta);

    if (post.excerpt) {
      const p = document.createElement('p');
      p.className = 'post-excerpt';
      p.textContent = post.excerpt;
      text.append(p);
    }
    card.append(text);
    return card;
  }));
}
