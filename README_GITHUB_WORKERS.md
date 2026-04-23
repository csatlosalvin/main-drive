# CloudDrive Web Frontend - GitHub + Cloudflare Workers

Deploy CloudDrive to GitHub and automatically publish to Cloudflare Workers.

## 📋 Quick Start (3 Minutes)

### 1️⃣ Initialize GitHub

```bash
cd web

# Windows
setup-github.bat

# Or Mac/Linux
bash setup-github.sh

# Or manually:
git init
git add .
git commit -m "Initial commit"
```

### 2️⃣ Create GitHub Repository

1. Go to https://github.com/new
2. Create repository named `clouddrive-web`
3. Copy the HTTPS URL

### 3️⃣ Push Code to GitHub

```bash
git remote add origin https://github.com/YOUR_USERNAME/clouddrive-web.git
git branch -M main
git push -u origin main
```

### 4️⃣ Set Up Cloudflare Secrets

1. Go to your GitHub repo → **Settings** → **Secrets and variables** → **Actions**
2. Add these 3 secrets:

| Name | Value |
|------|-------|
| `CLOUDFLARE_API_TOKEN` | From https://dash.cloudflare.com/profile/api-tokens |
| `CLOUDFLARE_ACCOUNT_ID` | From https://dash.cloudflare.com (in URL bar) |
| `CLOUDDRIVE_API_URL` | Your backend URL: `https://your-api.com` |

### 5️⃣ Update Backend URL

Edit `wrangler.toml`:

```toml
[env.production.vars]
API_URL = "https://your-backend-domain.com"  # Change this!
```

### 6️⃣ Deploy!

```bash
git add wrangler.toml
git commit -m "Update backend URL"
git push origin main
```

**Done!** Check your Worker at:
```
https://clouddrive-web.{ACCOUNT_NAME}.workers.dev
```

---

## 📚 Full Documentation

See [GITHUB_WORKERS.md](GITHUB_WORKERS.md) for detailed setup instructions.

## 🎯 What This Does

```
┌─────────────────────────────────────────────────────────────┐
│  You push code to GitHub                                     │
│              ↓                                                │
│  GitHub Actions runs automatically                           │
│              ↓                                                │
│  Wrangler builds and deploys to Cloudflare Workers          │
│              ↓                                                │
│  Your app is live at clouddrive-web.workers.dev             │
└─────────────────────────────────────────────────────────────┘
```

## ✨ Features

✅ **Automatic Deployment**: Every push to `main` auto-deploys  
✅ **Global CDN**: Cloudflare Workers edge network worldwide  
✅ **Free Tier**: 100,000 requests/day free  
✅ **Environment Variables**: Different API URLs for prod/staging  
✅ **GitHub-Integrated**: All from your repo  

## 📁 Key Files

| File | Purpose |
|------|---------|
| `src/index.js` | Cloudflare Worker code |
| `index.html` | Frontend app (login + file manager) |
| `wrangler.toml` | Worker configuration |
| `.github/workflows/deploy.yml` | GitHub Actions automation |
| `package.json` | Dependencies |

## 🔑 Required Secrets

Before deployment, add these GitHub Secrets:

### `CLOUDFLARE_API_TOKEN`
1. Go to https://dash.cloudflare.com/profile/api-tokens
2. Click **Create Token**
3. Use template: **Edit Cloudflare Workers**
4. Copy the token

### `CLOUDFLARE_ACCOUNT_ID`
1. Go to https://dash.cloudflare.com
2. Look at URL: `https://dash.cloudflare.com/{ACCOUNT_ID}/`
3. Copy your Account ID

### `CLOUDDRIVE_API_URL`
Your backend server URL, e.g.:
- `https://api.yourdomain.com`
- `https://clouddrive-backend.herokuapp.com`
- Your cloud server URL

## 🚀 Deployment Workflow

### Every Push Triggers:

```mermaid
graph LR
    A["git push origin main"] -->|GitHub Actions| B["npm install"]
    B -->|esbuild| C["npm run build"]
    C -->|wrangler| D["Deploy to Workers"]
    D --> E["✅ Live!"]
```

### Manual Deployment (if needed)

```bash
cd web
npm install
npm run deploy
```

## 🧪 Local Development

```bash
cd web

# Install dependencies
npm install

# Run locally on localhost:8787
npm run dev

# Open: http://localhost:8787
```

## ⚙️ Configuration

### Change Backend URL

Edit `wrangler.toml`:

```toml
[env.production.vars]
API_URL = "https://your-api.com"

[env.staging.vars]
API_URL = "https://staging-api.com"
```

### Change Worker Name

In `wrangler.toml`:
```toml
name = "clouddrive-web"  # Change this
```

And in `.github/workflows/deploy.yml`, update the `workingDirectory`.

### Custom Domain

1. Go to https://dash.cloudflare.com/workers
2. Click your Worker
3. **Triggers** → **Routes** → Add route
4. Example: `files.yourdomain.com/*`

## 🛠️ Troubleshooting

### "Error: Missing Cloudflare Credentials"
→ Add GitHub Secrets (see above)

### "Cannot connect to API"
→ Update `CLOUDDRIVE_API_URL` secret with correct backend URL

### "Deployment failed"
→ Check GitHub Actions log (repo → Actions tab)

### "Worker not found"
→ Make sure worker name in `wrangler.toml` matches: `clouddrive-web`

## 📊 Monitoring

### Check Deployment Status

```bash
git clone https://github.com/YOUR_USERNAME/clouddrive-web.git
cd clouddrive-web
git log --oneline  # See commit history
```

### View Worker Logs

1. https://dash.cloudflare.com/workers
2. Click `clouddrive-web`
3. **Logs** tab

### Check GitHub Actions

Your repo → **Actions** tab → See all deployments

## 💰 Pricing

**Cloudflare Workers Free Tier:**
- 100,000 requests/day
- Unlimited duration
- Global distribution
- Perfect for personal use!

## 🔒 Security

- Secrets are encrypted in GitHub (never exposed)
- API token only used during deployment
- Worker code runs on Cloudflare edge servers
- Backend URL injected at deployment time

## 📝 Environment-Specific Deployments

In `wrangler.toml`:

```toml
[env.production]
routes = [
  { pattern = "files.yourdomain.com/*", zone_name = "yourdomain.com" }
]
vars = { ENVIRONMENT = "production", API_URL = "https://api.yourdomain.com" }

[env.staging]
vars = { ENVIRONMENT = "staging", API_URL = "https://staging-api.com" }
```

Deploy to staging:
```bash
npm run deploy -- --env staging
```

Deploy to production:
```bash
npm run deploy -- --env production
```

## 🎓 How It Works

1. **Code stored on GitHub** - Version control + backup
2. **Push triggers GitHub Actions** - Automated workflow
3. **Wrangler builds code** - Prepares for deployment
4. **Cloudflare deploys** - Goes live globally
5. **Users access via Workers URL** - Fast, secure, global

## 🔄 Updates

To deploy updates:

```bash
# Make changes
echo "// Updated code" >> src/index.js

# Commit and push
git add .
git commit -m "Update Worker logic"
git push origin main

# Automatically deployed! ✅
```

## 📚 Learn More

- **Cloudflare Workers**: https://developers.cloudflare.com/workers/
- **Wrangler CLI**: https://developers.cloudflare.com/wrangler/
- **GitHub Actions**: https://docs.github.com/actions/

## ❓ FAQ

**Q: Does it cost money?**  
A: No! Cloudflare Workers free tier includes 100K requests/day.

**Q: How fast is it?**  
A: Workers run on Cloudflare's global edge network - < 10ms latency anywhere.

**Q: Can I use a custom domain?**  
A: Yes! Add a route in Cloudflare Workers dashboard.

**Q: What if my API goes down?**  
A: Users will see an error. The Worker itself stays running.

**Q: Can I preview before deploying?**  
A: Yes! Use `npm run dev` to test locally first.

## 🎉 You're Ready!

1. ✅ Code on GitHub
2. ✅ Automated deployment to Cloudflare Workers
3. ✅ Your CloudDrive is live globally

Share your Worker URL with others to use CloudDrive!

---

**Need help?** See [GITHUB_WORKERS.md](GITHUB_WORKERS.md) for detailed instructions.
