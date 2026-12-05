# GodUpload — Create Post

`GodUpload-Create-Post.html` is a single, self-contained deliverable: HTML, CSS,
Vanilla JS, inline SVG icons and an embedded Vazirmatn variable font. It must keep
working when opened directly from disk, so do not split it into external assets or
add framework dependencies.

## Run

```bash
docker compose -f docker-compose.base44.yml up -d
```

`serve.mjs` (Node built-ins only) serves the page on port 3000:
- `/` → redirects to `/GodUpload-Create-Post.html`
- `/download` → same file with `Content-Disposition: attachment`
- `/download.zip` → the deliverable plus server/compose/docs as `GodUpload-Create-Post.zip`
- `/health` → `ok`

## Verify

Open `http://localhost:3000/` and exercise: text entry + counter + live preview,
emoji insert, drag/drop or file selection (simulated upload), the existing-files
dialog (search/filter/single selection), attachment removal, publish success, the
demo-failure switch (input is preserved), theme toggle, mobile preview collapse and
the mobile sidebar drawer.

## Server contract

The form keeps `csrf`, `body`, `existing_file_id`, `uploaded_file_id`, `media` and
all `data-*` hooks. In the standalone file `CONFIG.DEMO = true` blocks real uploads
and posts. In production, set it to `false` and replace the simulated upload and
publish steps with the existing upload-host XHR and `create-post.php` submission.
Keep `CONFIG.POST_MAX_LENGTH` and `CONFIG.MAX_UPLOAD_BYTES` in sync with the server.
