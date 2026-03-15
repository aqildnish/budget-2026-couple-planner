# Free Hosting (Ready)

This project is now configured for free static hosting.

## Option 1 (Recommended): GitHub Pages (Auto Deploy)

Already included:
- `.github/workflows/deploy-pages.yml`
- `.nojekyll`

### One-time steps
1. Create a new GitHub repository.
2. Upload all files in this folder.
3. Set the default branch to `main`.
4. In GitHub repo settings, open **Pages** and set source to **GitHub Actions**.
5. Push your files.

After that, every push to `main` auto-deploys your site for free.

## Update Flow (Auto-Update Site)

Any time you change `index.html` (or any file), push to `main` and the live site updates automatically.

### Windows (easiest)
Run:

`publish-update.bat "your update message"`

### Bash / Git Bash
Run:

`bash publish-update.sh "your update message"`

Then wait about 1-2 minutes and refresh the live URL.

## Option 2: Netlify (Free)

Already included:
- `netlify.toml`

### Steps
1. Log in to Netlify.
2. Click **Add new site** → **Import an existing project**.
3. Connect your GitHub repo.
4. Deploy.

## Option 3: Vercel (Free)

Already included:
- `vercel.json`

### Steps
1. Log in to Vercel.
2. Import your GitHub repository.
3. Deploy.

## Notes
- Realtime collaboration uses TogetherJS and works best over HTTPS.
- No backend server is required for hosting.
