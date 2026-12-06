# GodUpload — Article Reader demo

This repository currently contains the standalone article-reading deliverable requested for
`article.php`: **`GodUpload-Article-Reader.html`**.

## Run / verify

```bash
docker compose -f docker-compose.base44.yml up -d --build
curl -sI http://localhost:3000/            # 302 -> /GodUpload-Article-Reader.html
curl -s  http://localhost:3000/GodUpload-Article-Reader.html | head
curl -sI http://localhost:3000/download    # Content-Disposition: attachment
curl -sI http://localhost:3000/download.zip # ZIP archive (application/zip, attachment)
```

- The file is 100% self-contained: internal CSS, internal Vanilla JS, inline SVG icons, and
  two data-URI illustrations. No build step, no npm, no backend requests.
- Nginx serves the repo root read-only on host port 3000; edits to the HTML are live immediately.
- `/download` serves the same file as an attachment (`GodUpload-Article-Reader.html`).
- `/download.zip` serves the file zipped (`GodUpload-Article-Reader.zip`). The archive is rebuilt
  from the mounted HTML by `.base44/40-build-zip.sh` on every container start, so restart the
  `web` service after editing the HTML to refresh the download.
- `GodUpload-Article-Reader.html` is the only product file. The compose/nginx files exist only
  to preview and download it inside the sandbox.

## Notes for production mapping

- Block markup keeps the production hooks: `data-article-content`, `data-article-toc`,
  `data-copy-code`, `data-share-article`, `data-copy-link`.
- All 14 builder blocks are represented: hero, heading, text, image, button, quote, list, code,
  html, callout, divider, spacer, stats, columns.
- The sample article, view count, reading time, statistics, and illustrations are demonstration
  data, labelled as such in the page. Production should use the server's real reading-time,
  view count, canonical URL, featured image, and `sanitize_safe_html()` output.
- The draft ribbon and the “article not found” state are demo toggles in the floating
  “کنترل‌های نمایش” panel; production renders the ribbon only for authorized admins and keeps
  the 404 response with `noindex,nofollow`.
