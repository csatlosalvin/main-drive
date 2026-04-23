# Cloudflare Pages Configuration

## Setup Steps

1. **Connect your repository to Cloudflare Pages:**
   - Go to https://dash.cloudflare.com/pages
   - Click "Create a project"
   - Select "Connect to Git"
   - Authorize GitHub/GitLab
   - Select repository and branch

2. **Configure build settings:**
   - Project name: `clouddrive-web`
   - Production branch: `main`
   - Build command: (leave empty - this is static content)
   - Build output directory: `.` (current directory)
   - Root directory: `web/`

3. **Environment Variables:**
   - Go to Settings → Environment variables
   - Add variable: `CLOUDDRIVE_API` = your backend URL
   - Example: `https://api.yourdomain.com`

4. **Deploy:**
   - Push changes to your branch
   - Cloudflare automatically redeploys

## Access Your Site

Once deployed, you'll get a URL like:
```
https://clouddrive-web.pages.dev
```

Or connect a custom domain:
- Go to Custom domain
- Add your domain (e.g., files.yourdomain.com)

## Dynamic Configuration

The `index.html` reads the backend URL from:
1. Environment variable `CLOUDDRIVE_API`
2. Falls back to `http://localhost:8000`

To use environment variables, install wrangler:
```bash
npm install --save-dev wrangler
```

Then create `wrangler.toml` with your settings.

## Automatic Deployments

Every git push to `main` branch automatically deploys to Cloudflare Pages.

To skip deployment, add `[skip]` in commit message:
```
git commit -m "Update docs [skip]"
```

## More Information

- Cloudflare Pages docs: https://developers.cloudflare.com/pages
- Wrangler CLI: https://developers.cloudflare.com/wrangler
