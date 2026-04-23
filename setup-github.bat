@echo off
REM Quick GitHub + Cloudflare Workers Setup Script for Windows

echo.
echo ==========================================
echo CloudDrive GitHub + Workers Setup
echo ==========================================
echo.

REM Check if git is installed
git --version >nul 2>&1
if errorlevel 1 (
    echo FAILED: Git is not installed!
    echo Download from: https://git-scm.com/download/win
    pause
    exit /b 1
)

echo OK - Git found
echo.

REM Check if index.html exists
if not exist "index.html" (
    echo FAILED: index.html not found!
    echo Please run this script from the 'web' directory
    pause
    exit /b 1
)

echo OK - Found web files
echo.

REM Initialize git if needed
if not exist ".git" (
    echo Setting up git repository...
    git init
    git add .
    git commit -m "Initial CloudDrive frontend commit"
    echo OK - Git initialized
) else (
    echo OK - Git already initialized
)

echo.
echo ==========================================
echo Next Steps:
echo ==========================================
echo.
echo 1. Create a GitHub repository:
echo    https://github.com/new
echo.
echo 2. Add remote and push:
echo    git remote add origin https://github.com/YOUR_USERNAME/clouddrive-web.git
echo    git branch -M main
echo    git push -u origin main
echo.
echo 3. Get Cloudflare API Token:
echo    https://dash.cloudflare.com/profile/api-tokens
echo.
echo 4. Add GitHub Secrets (Repo Settings ^> Secrets and variables ^> Actions):
echo    - CLOUDFLARE_API_TOKEN
echo    - CLOUDFLARE_ACCOUNT_ID
echo    - CLOUDDRIVE_API_URL
echo.
echo 5. Update wrangler.toml with your API URL
echo.
echo ==========================================
echo For detailed instructions, see:
echo GITHUB_WORKERS.md
echo ==========================================
echo.
pause
