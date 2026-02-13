# Valentine

Simple static site — "Will you be my Valentine?".

Run locally:

```powershell
.\serve.ps1 -Port 8000
# or, if you have Python:
python -m http.server 8000
```

Publish to GitHub Pages:

1. Create a GitHub repository for this project (or let the `gh` CLI create one).
2. Push the `main` branch to GitHub. GitHub Actions will publish the site using the included workflow.

After pushing, GitHub Pages will provide a public URL like `https://<user>.github.io/<repo>`.Valentine Link — Simple single-file site

Files:
- index.html
- style.css
- script.js

Run locally:
- Open `index.html` in any modern browser (double-click or `File → Open`).

Host it (quick options):
- GitHub Pages: create a repo, push these files to `main`, enable Pages from `main` branch.
- Netlify / Vercel: drag-and-drop the folder or connect the repo and deploy.

Optional: Create a short shareable link using any URL shortener (Bitly) after hosting.

Customization:
- Edit the question text in `index.html`.
- Replace the heart or add images in `style.css`/`index.html`.

Enjoy — want a custom color/theme or a short landing animation? Reply and I’ll tweak it.