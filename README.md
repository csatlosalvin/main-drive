# CloudDrive Web Frontend

CloudDrive is a personal cloud storage application. This folder contains the web frontend (UI) that connects to your CloudDrive backend server.

## Features

✅ **Complete Login/Register System** - Create accounts and authenticate securely
✅ **File Management** - Upload, download, delete, and organize files
✅ **Folder Support** - Create and navigate folders
✅ **Search** - Find files by name instantly
✅ **File Sharing** - Generate shareable links with 24-hour expiration
✅ **Statistics** - View storage usage and file count
✅ **Token-Based Security** - JWT authentication with localStorage token storage
✅ **Responsive Design** - Works on desktop, tablet, and mobile

## Folder Structure

```
web/
├── index.html          # Main application (login + file manager)
├── package.json        # Project metadata
├── wrangler.toml       # Cloudflare Workers config
├── _redirects          # Cloudflare Pages routing config
└── README.md           # This file
```

## Setup Instructions

### 1. **For Local Testing (Before Uploading to Cloudflare)**

Make sure your CloudDrive backend is running:
```bash
cd CloudDrive-CSharp
.\dist\CloudDrive.exe
```

Then serve the web folder locally:
```bash
cd web
python -m http.server 3000
```

Visit: `http://localhost:3000`

**Note**: The app uses `http://localhost:8000` as the API endpoint. Update the `API_BASE` constant in `index.html` if your backend is at a different address.

### 2. **Deploying to Cloudflare Pages**

#### Option A: Using Cloudflare Dashboard

1. Go to [Cloudflare Dashboard](https://dash.cloudflare.com)
2. Select **Pages** from the left sidebar
3. Click **Create a project**
4. Connect your Git repository (or use direct upload)
5. Select the `web` folder as your project root
6. Click **Save and Deploy**

#### Option B: Using Wrangler CLI

1. Install Wrangler:
```bash
npm install -g wrangler
```

2. Login to Cloudflare:
```bash
wrangler login
```

3. Deploy:
```bash
cd web
wrangler pages deploy .
```

### 3. **After Deployment - Update Backend URL**

Once deployed to Cloudflare, you need to update the API endpoint:

1. Open `index.html` in your editor
2. Find this line:
```javascript
const API_BASE = 'http://localhost:8000';
```

3. Replace with your actual backend URL:
```javascript
const API_BASE = 'https://your-backend-domain.com';
```

4. Or update line to read from environment variable:
```javascript
const API_BASE = window.CLOUDDRIVE_API || 'http://localhost:8000';
```

Then redeploy to Cloudflare Pages.

## Configuration

### Environment Variables (for Cloudflare)

In your Cloudflare Pages project settings, you can set environment variables:

| Variable | Value |
|----------|-------|
| `CLOUDDRIVE_API` | Your CloudDrive backend URL (e.g., `https://api.yourdomain.com`) |

Then in `index.html`, read it:
```javascript
const API_BASE = window.CLOUDDRIVE_API || 'http://localhost:8000';
```

## Usage

### Login
1. Open the app
2. Enter username (3+ characters) and password (6+ characters)
3. Click "Sign In"

### Register
1. Click "Create one" on the login page
2. Choose a username and password
3. Confirm password
4. Click "Create Account"

### Upload Files
1. Click "📤 Upload File"
2. Select one or more files
3. Files are uploaded to the current folder

### Create Folders
1. Click "📁 New Folder"
2. Enter folder name
3. Click "Create"

### Download Files
1. Click "⬇️ Download" on any file
2. File downloads automatically

### Share Files
1. Click "🔗 Share" on any file
2. A shareable link is generated (24-hour expiry)
3. Copy and share the link

### Search
1. Type in the search box
2. Files matching the query appear instantly

### Logout
1. Click "Logout" in the top-right corner
2. You'll be returned to the login page

## API Endpoints

The frontend connects to these backend endpoints:

| Method | Endpoint | Purpose |
|--------|----------|---------|
| POST | `/api/auth/register` | Create new account |
| POST | `/api/auth/login` | Login and get JWT token |
| GET | `/api/files` | List files in a folder |
| POST | `/api/upload` | Upload a file |
| GET | `/api/download/{path}` | Download a file |
| DELETE | `/api/files/{path}` | Delete file or folder |
| POST | `/api/folders` | Create a folder |
| GET | `/api/search` | Search files |
| POST | `/api/share` | Generate share link |
| GET | `/share/{token}` | Download shared file |
| GET | `/api/stats` | Get storage statistics |

## Authentication

The app uses **JWT (JSON Web Token)** authentication:

1. When you login/register, the backend returns a token
2. This token is stored in browser's `localStorage`
3. All API calls include the token in the `Authorization: Bearer {token}` header
4. Tokens expire after 7 days

## Security Features

✅ Password hashing with BCrypt
✅ JWT token-based authentication
✅ Rate limiting (60 requests/minute)
✅ Failed login lockout (5 attempts = 15 min lockout)
✅ CORS enabled for cross-origin requests
✅ 24-hour share link expiration

## Troubleshooting

### "Connection refused" error
- Make sure CloudDrive backend is running on port 8000
- Update `API_BASE` if backend is on different address

### "Cannot find module" after deployment
- This is normal - it's a static HTML app, no modules needed

### Login fails but works locally
- Check that `API_BASE` points to correct backend URL
- Check backend CORS settings
- Backend may not be accessible from Cloudflare's servers

### Files not persisting
- Verify CloudDrive backend is saving to `dist/cloud_storage/` folder
- Check file permissions on the storage folder
- Restart backend if files disappear

## Backend Setup

If you haven't set up the CloudDrive backend yet:

1. Navigate to the `CloudDrive-CSharp` folder
2. Run: `.\build.bat`
3. Run: `.\dist\CloudDrive.exe`
4. Backend will start on `http://0.0.0.0:8000`

See `CloudDrive-CSharp/START_HERE.md` for detailed backend instructions.

## Development

### Modifying the Frontend

1. Edit `index.html` directly
2. For local testing: Reload browser (Ctrl+R) to see changes
3. For Cloudflare: Redeploy with `wrangler pages deploy .`

### Adding New Features

The frontend uses vanilla JavaScript (no frameworks). All code is in the `<script>` section of `index.html`.

Key functions:
- `handleLogin()` - Authentication
- `loadFiles()` - Load file list
- `uploadFile()` - File upload
- `shareFile()` - Generate share link
- `getHeaders()` - Add auth token to requests

## Support

For issues with the backend, see: `CloudDrive-CSharp/README.md`
For issues with frontend, check console for errors: **F12 → Console**

## License

MIT License - Feel free to modify and deploy!
