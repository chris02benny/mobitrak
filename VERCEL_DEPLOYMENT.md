# Deploying MobiTrak Frontend to Vercel

## Prerequisites
1. A Vercel account (sign up at https://vercel.com)
2. Vercel CLI installed globally (optional but recommended)
3. Your backend API deployed and accessible

## Method 1: Deploy via Vercel CLI (Recommended)

### Step 1: Install Vercel CLI
```powershell
npm install -g vercel
```

### Step 2: Login to Vercel
```powershell
vercel login
```

### Step 3: Navigate to Frontend Directory
```powershell
cd "d:\MCA Integrated\S9\Mobitrak\frontend"
```

### Step 4: Deploy
```powershell
# For first deployment (production)
vercel --prod

# For preview deployment
vercel
```

### Step 5: Set Environment Variables
After deployment, set your environment variables in Vercel dashboard:
1. Go to your project settings
2. Navigate to "Environment Variables"
3. Add: `VITE_API_URL` with your backend URL (e.g., `https://your-backend.herokuapp.com`)

### Step 6: Redeploy with Environment Variables
```powershell
vercel --prod
```

## Method 2: Deploy via Vercel Dashboard

### Step 1: Push to GitHub
Make sure your code is pushed to a GitHub repository.

### Step 2: Import Project
1. Go to https://vercel.com/new
2. Click "Import Project"
3. Select your GitHub repository
4. Select the `frontend` folder as the root directory

### Step 3: Configure Project
- **Framework Preset**: Vite
- **Build Command**: `npm run build`
- **Output Directory**: `dist`
- **Install Command**: `npm install`

### Step 4: Add Environment Variables
Before deploying, add the following environment variable:
- **Name**: `VITE_API_URL`
- **Value**: Your backend API URL (e.g., `https://your-backend.herokuapp.com`)

### Step 5: Deploy
Click "Deploy" and wait for the build to complete.

## Method 3: Connect Git Repository (Automatic Deployments)

### Step 1: Connect Repository
1. Go to Vercel Dashboard
2. Click "Add New Project"
3. Import your GitHub repository
4. Set root directory to `frontend`

### Step 2: Configure Build Settings
- **Framework**: Vite
- **Root Directory**: `frontend`
- **Build Command**: `npm run build`
- **Output Directory**: `dist`

### Step 3: Environment Variables
Add in Vercel dashboard:
```
VITE_API_URL=https://your-backend-api.com
```

### Step 4: Deploy
Click "Deploy". Future commits to `master` will auto-deploy.

## Important Configuration Files

### 1. vercel.json
Already configured with:
- SPA routing (all routes redirect to index.html)
- Asset caching headers
- Build settings

### 2. vite.config.js
Updated with:
- Environment variable support
- Production build optimizations
- Code splitting for better performance

### 3. .env.example
Template for environment variables (create `.env.local` for local development)

## Post-Deployment Checklist

- [ ] Verify environment variables are set correctly
- [ ] Test all routes work (SPA routing)
- [ ] Check API calls are reaching your backend
- [ ] Verify Google OAuth redirect URIs include your Vercel domain
- [ ] Test authentication flow
- [ ] Check that assets load correctly
- [ ] Verify responsive design on different devices

## Update Backend CORS Settings

Make sure your backend allows requests from your Vercel domain:

```javascript
// In your backend server.js or similar
const cors = require('cors');

app.use(cors({
  origin: [
    'http://localhost:5173',
    'https://your-vercel-app.vercel.app',
    'https://your-custom-domain.com'
  ],
  credentials: true
}));
```

## Update Google OAuth Settings

Add your Vercel URL to Google OAuth authorized origins:
1. Go to Google Cloud Console
2. Navigate to APIs & Services > Credentials
3. Edit your OAuth 2.0 Client ID
4. Add to **Authorized JavaScript origins**:
   - `https://your-vercel-app.vercel.app`
5. Add to **Authorized redirect URIs**:
   - `https://your-vercel-app.vercel.app`

## Custom Domain (Optional)

To add a custom domain:
1. Go to your project in Vercel
2. Navigate to "Settings" > "Domains"
3. Add your custom domain
4. Update DNS records as instructed by Vercel
5. Update CORS and OAuth settings with new domain

## Troubleshooting

### Build Fails
- Check that all dependencies are in `package.json`
- Verify Node.js version compatibility
- Check build logs for specific errors

### API Calls Fail
- Verify `VITE_API_URL` is set correctly
- Check backend CORS settings
- Ensure backend is accessible from Vercel

### Routes Return 404
- Verify `vercel.json` rewrites are configured
- Check that SPA routing is working

### Environment Variables Not Working
- Ensure variables start with `VITE_`
- Redeploy after adding variables
- Check they're visible in deployment logs (not the values, but that they're set)

## Monitoring and Analytics

Consider adding:
- Vercel Analytics (built-in)
- Error tracking (Sentry, LogRocket)
- Performance monitoring

## Commands Reference

```powershell
# Local development
npm run dev

# Build for production
npm run build

# Preview production build locally
npm run preview

# Deploy to Vercel (production)
vercel --prod

# Deploy preview
vercel

# View deployment logs
vercel logs [deployment-url]
```

## Additional Resources

- [Vercel Documentation](https://vercel.com/docs)
- [Vite Deployment Guide](https://vitejs.dev/guide/static-deploy.html)
- [Environment Variables in Vite](https://vitejs.dev/guide/env-and-mode.html)
