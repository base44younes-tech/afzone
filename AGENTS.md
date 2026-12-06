# GodUpload Journal — working notes

## What this is

`GodUpload-Journal.html` is a single, self-contained editorial prototype for the
production `articles.php` page. It has no build step, no package manager and no
framework: HTML5, internal CSS3, vanilla JavaScript and inline SVG only.

## Run / preview

The repo is served statically by nginx from the repo root:

```bash
docker compose -f docker-compose.base44.yml up -d
```

- `http://localhost:3000/` serves `GodUpload-Journal.html` (nginx `index`).
- `http://localhost:3000/download` returns the file as an attachment.
- The bind mount is read-only, so edits appear immediately; no rebuild needed.

## Things that are easy to miss

- The 15 articles are **demonstration content** rendered statically in `#grid`.
  They are clearly labelled in the page. Do not present their view counts as real.
- Search filters the already-rendered demo cards on the client (220 ms debounce)
  and reads/writes the real `?q=` and `?page=` GET parameters. Production must
  keep the server-side search (`title` + `excerpt`) and 12-per-page pagination.
- The first card gets `.is-featured` only on page 1 with no active query; it is
  the same `<article>` element, never duplicated.
- Theme choice is stored in `localStorage` under `gu-theme`; default is dark.
- Production integration notes are HTML comments inside the file (canonical,
  `noindex,follow` for search, PHP `foreach` loop, real slug route).
- Demo artwork is inline SVG data URIs; articles 6 and 14 intentionally show the
  branded no-image fallback.

## Verify

- `curl -s http://localhost:3000/ | rg "GodUpload Journal"`
- In a browser: search, clear, empty state, pagination, theme toggle, mobile menu,
  and keyboard focus. There is no automated test suite.
