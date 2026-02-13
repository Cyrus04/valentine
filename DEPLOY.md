Deploying `bundle.html` — GitHub Pages and Netlify

Quick checklist
- Ensure the folder contains `index.html` or `bundle.html` at the project root.

GitHub Pages (repository site)
1. Create a new GitHub repository (web UI) or with `gh`:

```bash
# replace <username> and <repo>
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/<username>/<repo>.git
git push -u origin main
```

2. Enable Pages in the repo settings:
- Go to `Settings` → `Pages` → `Source`
- Select branch `main` and folder `/ (root)` then Save.
- The site will be available at: `https://<username>.github.io/<repo>/`

Notes:
- If you want a user site, name the repo `<username>.github.io` and push `index.html` to `main`.

Netlify (drag-and-drop or connect repo)
Option A — Drag-and-drop (fast):
- Open https://app.netlify.com/drop and drop the project folder (containing `bundle.html` or `index.html`).
- Netlify will deploy and give you a public URL instantly.

Option B — Connect a GitHub repo:
- Create the GitHub repo and push (same commands as above).
- In Netlify, click "New site from Git" → choose Git provider → pick the repo → Deploy settings: publish directory `.` → Deploy site.

Option C — Netlify CLI (from your machine):

```bash
npm install -g netlify-cli
netlify login
# from project folder
netlify deploy --dir=. --prod
```

Short link
- After you have a public URL, shorten it with Bitly, TinyURL, or any URL shortener if you want a cute link to share.

Local preview (quick)

```bash
# from the folder with bundle.html
python -m http.server 8000
# open http://localhost:8000/bundle.html
```

If you want, I can:
- Create a ready-to-push git repo structure here and a ZIP for upload.
- Generate a `gh` CLI script to create the repo and push automatically (will need your GitHub username/token).
