# GitHub + Cloudflare Workers Deployment

This guide shows how to deploy CloudDrive to GitHub and then to Cloudflare Workers.

## Step 1: Create GitHub Repository

### Option A: Using GitHub Web (Easiest)

1. Go to https://github.com/new
2. Create a new repository:
   - **Repository name**: `clouddrive-web`
   - **Description**: `CloudDrive - Personal Cloud Storage Frontend`
   - **Visibility**: Public or Private (your choice)
   - **Initialize**: Don't add README/gitignore (we have these)
3. Click **Create repository**

### Option B: Using Git CLI

```bash
cd "c:\Users\Alvin\Desktop\projects\main drive\web"

# Initialize git
git init
git add .
git commit -m "Initial CloudDrive frontend commit"

# Create repo on GitHub first, then:
git remote add origin https://github.com/YOUR_USERNAME/clouddrive-web.git
git branch -M main
git push -u origin main
```

## Step 2: Upload Code to GitHub

Once you have a GitHub repository:

```bash
cd "c:\Users\Alvin\Desktop\projects\main drive\web"

# If not already a git repo:
git init

# Add all files
git add .

# Commit
git commit -m "Initial commit - CloudDrive frontend ready for Cloudflare Workers"

# Push to GitHub
git remote add origin https://github.com/YOUR_USERNAME/clouddrive-web.git
git branch -M main
git push -u origin main
```

## Step 3: Set Up Cloudflare Workers

### 3a: Get Cloudflare API Credentials

1. Go to https://dash.cloudflare.com/profile/api-tokens
2. Create a new API token:
   - **Permissions**: Include "Cloudflare Workers" scope
   - **Zone Resources**: "All zones" or specific zone
3. Copy the token (you'll need it)

Also get your **Account ID**:
1. Go to https://dash.cloudflare.com
2. Look at the URL: `https://dash.cloudflare.com/{ACCOUNT_ID}/`
3. Copy the account ID

### 3b: Add GitHub Secrets

1. Go to your GitHub repo
2. Settings → **Secrets and variables** → **Actions**
3. Add these secrets:

| Secret Name | Value |
|-------------|-------|
| `CLOUDFLARE_API_TOKEN` | Your API token from step 3a |
| `CLOUDFLARE_ACCOUNT_ID` | Your account ID from step 3a |
| `CLOUDDRIVE_API_URL` | Your backend URL (e.g., `https://api.yourdomain.com`) |

### 3c: Enable GitHub Actions

1. Go to your repo
2. **Actions** tab
3. Click **I understand my workflows** (if prompted)

## Step 4: Deploy

Every time you push to GitHub, it automatically deploys to Cloudflare Workers:

```bash
# Make a change
echo "// Updated" >> src/index.js

# Commit and push
git add .
git commit -m "Update Worker logic"
git push origin main
```

**Automatic deployment happens** → Check the Actions tab to see progress

## Step 5: Get Your Worker URL

After first deployment:

1. Go to https://dash.cloudflare.com/workers
2. Your `clouddrive-web` Worker should appear
3. Click it to get your URL:
   ```
   https://clouddrive-web.{accountname}.workers.dev
   ```

Share this URL with others to use CloudDrive!

## Configuration

### Environment Variables

Edit `wrangler.toml` to customize:

```toml
[env.production.vars]
API_URL = "https://your-api.com"  # Change this to your backend URL

[env.staging.vars]
API_URL = "https://staging-api.com"
```

### Custom Domain

To use your own domain (e.g., `files.yourdomain.com`):

1. Go to https://dash.cloudflare.com/workers
2. Click your Worker → **Triggers** → **Routes**
3. Add route: `files.yourdomain.com/*`
4. Zone: Select your domain

## Development & Testing

### Local Testing

```bash
cd web

# Install dependencies
npm install

# Run locally
npm run dev

# Open: http://localhost:8787
```

### Deploy Manually (if needed)

```bash
cd web

npm run deploy
```

## Troubleshooting

### "Error: Missing Cloudflare Credentials"
- Add secrets to GitHub Actions (see Step 3b)
- Verify `CLOUDFLARE_API_TOKEN` and `CLOUDFLARE_ACCOUNT_ID` are set

### "Worker not found"
- Check that `wrangler.toml` has correct name: `clouddrive-web`
- Verify GitHub Actions ran successfully (check Actions tab)

### "Cannot connect to API"
- Check `CLOUDDRIVE_API_URL` secret is set correctly
- Verify your backend is accessible (not just localhost)
- Backend must be publicly accessible from Cloudflare

### "HTML not loading"
- Check Worker logs: https://dash.cloudflare.com/workers
- Click your Worker → **Logs**
- Look for errors in the console

## File Structure

```
web/
├── src/
│   └── index.js              ← Worker code (handles requests)
├── index.html                ← SPA frontend
├── package.json              ← Dependencies
├── wrangler.toml             ← Worker config
├── .github/workflows/
│   └── deploy.yml            ← GitHub Actions automation
└── README.md
```

## How It Works

1. **GitHub**: Stores your code
2. **GitHub Actions**: Automatically runs when you push
3. **Wrangler CLI**: Builds and deploys to Cloudflare
4. **Cloudflare Workers**: Hosts your app globally

```
Your PC → git push → GitHub → GitHub Actions → Cloudflare Workers
                                    ↓
                            (automatic on push)
```

## API Endpoint Configuration

The Worker automatically injects your backend URL from the environment variable:

In `src/index.js`:
```javascript
const apiUrl = env.API_URL || 'http://localhost:8000';
const modifiedHtml = html.replace(
  "const API_BASE = 'http://localhost:8000'",
  `const API_BASE = '${apiUrl}'`
);
```

This means:
- GitHub secret `CLOUDDRIVE_API_URL` → Worker uses it
- Users accessing your Worker automatically get the correct API URL

## Cost

**Free tier includes**:
- 100,000 requests per day
- Unlimited duration
- Global CDN distribution

Perfect for personal cloud storage!

## Security Notes

- Never commit API tokens to GitHub (use Secrets)
- Worker runs at edge servers worldwide
- Backend should be HTTPS in production
- Rate limiting still applies from backend

## Next Steps

1. ✅ Push code to GitHub
2. ✅ Add Cloudflare secrets to GitHub
3. ✅ Enable GitHub Actions
4. ✅ Worker auto-deploys on each push
5. ✅ Share your Worker URL: `https://clouddrive-web.{name}.workers.dev`

## Support

- Worker logs: https://dash.cloudflare.com/workers
- GitHub Actions: Your repo → Actions tab
- Cloudflare docs: https://developers.cloudflare.com/workers/
- Wrangler docs: https://developers.cloudflare.com/wrangler/

## License

MIT - Free to use and modify!
