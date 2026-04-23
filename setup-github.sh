#!/bin/bash
# Quick GitHub + Cloudflare Workers Setup Script

echo "=========================================="
echo "CloudDrive GitHub + Workers Setup"
echo "=========================================="
echo ""

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo "❌ Git is not installed. Please install git first."
    echo "   Download: https://git-scm.com/download/win"
    exit 1
fi

echo "✅ Git found"
echo ""

# Check if in correct directory
if [ ! -f "index.html" ]; then
    echo "❌ Error: index.html not found!"
    echo "   Please run this script from the 'web' directory"
    exit 1
fi

echo "✅ Found web files"
echo ""

# Initialize git if needed
if [ ! -d ".git" ]; then
    echo "📌 Initializing git repository..."
    git init
    git add .
    git commit -m "Initial CloudDrive frontend commit"
    echo "✅ Git initialized"
else
    echo "✅ Git already initialized"
fi

echo ""
echo "=========================================="
echo "Next Steps:"
echo "=========================================="
echo ""
echo "1. Create a GitHub repository:"
echo "   https://github.com/new"
echo ""
echo "2. Add remote and push:"
echo "   git remote add origin https://github.com/YOUR_USERNAME/clouddrive-web.git"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo "3. Get Cloudflare API Token:"
echo "   https://dash.cloudflare.com/profile/api-tokens"
echo ""
echo "4. Add GitHub Secrets:"
echo "   - CLOUDFLARE_API_TOKEN"
echo "   - CLOUDFLARE_ACCOUNT_ID"
echo "   - CLOUDDRIVE_API_URL"
echo ""
echo "   Go to: Repo Settings → Secrets and variables → Actions"
echo ""
echo "5. Update wrangler.toml with your API URL:"
echo "   [env.production.vars]"
echo "   API_URL = \"https://your-backend-api.com\""
echo ""
echo "=========================================="
echo "For detailed instructions, see:"
echo "GITHUB_WORKERS.md"
echo "=========================================="
