# GodUpload · File Analytics (standalone prototype)

## What runs here
- `GodUpload-File-Analytics.html` is a single, self-contained static page: HTML5, CSS3, vanilla JS, inline SVG, embedded Vazirmatn font. No npm, build step, or dev server is required.
- `docker-compose.base44.yml` serves the repo root with nginx on host port 3000 and redirects `/` to the analytics page. nginx serves files directly from the bind mount, so edits appear on reload without an image rebuild.
- The page makes no network requests. All numbers come from the deterministic sample dataset in `FILE_SEEDS` / `buildFiles()` inside the file and are labelled as demo data in the UI.

## Production integration is NOT wired
This branch contains no PHP source, so no statistics route is assumed and `views.php` is deliberately not assumed to exist. The comment block at the top of `GodUpload-File-Analytics.html` documents the expected server payload, ownership/auth/CSRF rules, and the requirement to aggregate existing indexed events rather than add tables. Replace only the sample-data block when the real route is identified; keep the render functions.

## Verify
```bash
docker compose -f docker-compose.base44.yml up -d --build
curl -sI http://localhost:3000/GodUpload-File-Analytics.html
curl -s http://localhost:3000/ | head
```
Then open `/GodUpload-File-Analytics.html` in the preview. Check: theme toggle, date ranges (including the custom range popover), series legend toggles, chart tooltip, top-file metric/scope toggles, table search/sort/type/upload filters/pagination, row details drawer (focus/Escape/backdrop), copy-link feedback, and CSV export.

## Notes
- The page uses Asia/Tehran for “today” and Persian calendar formatting via `Intl`; sample history covers the last 90 days.
- Unique views/downloads, geography, referrers, browser/device data are intentionally absent because the sample backend does not record them.
- No polling, WebSocket, animation loop, or external chart library. The main chart redraws only on state change or resize.
