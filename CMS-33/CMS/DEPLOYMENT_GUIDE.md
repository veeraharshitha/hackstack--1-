# 🚀 Deployment Guide

## Environment Variables

### Backend (.env)
Located at: `CMS/backend/.env`

```env
PORT=5000
MONGODB_URI=mongodb+srv://satyaa:satyaa14@cluster0.kwdu6qx.mongodb.net/complaint_management
JWT_SECRET=complaint_management_secret_key_2024_change_in_production
NODE_ENV=production

# Cloudinary Configuration
CLOUDINARY_CLOUD_NAME=dv8vaseur
CLOUDINARY_API_KEY=717732584243594
CLOUDINARY_API_SECRET=94w0MbskCQzyv_DHDODl5X6M8aM
```

### Frontend (.env.production)
Located at: `CMS/frontend/.env.production`

```env
REACT_APP_API_URL=https://your-backend-url.com
```

## Deployment Steps

### 1. Deploy Backend (Railway/Render/Heroku)

**Railway:**
1. Go to [railway.app](https://railway.app)
2. Create new project → Deploy from GitHub
3. Select your repository
4. Add environment variables from backend .env
5. Railway will auto-detect Node.js and deploy
6. Copy your backend URL (e.g., `https://your-app.railway.app`)

**Render:**
1. Go to [render.com](https://render.com)
2. New → Web Service
3. Connect your GitHub repository
4. Build Command: `cd backend && npm install`
5. Start Command: `cd backend && npm start`
6. Add environment variables
7. Deploy

### 2. Deploy Frontend (Vercel/Netlify)

**Vercel:**
1. Go to [vercel.com](https://vercel.com)
2. Import your GitHub repository
3. Framework Preset: Create React App
4. Root Directory: `CMS/frontend`
5. Build Command: `npm run build`
6. Output Directory: `build`
7. Add environment variable:
   - `REACT_APP_API_URL` = Your backend URL from step 1
8. Deploy

**Netlify:**
1. Go to [netlify.com](https://netlify.com)
2. New site from Git
3. Select repository
4. Base directory: `CMS/frontend`
5. Build command: `npm run build`
6. Publish directory: `build`
7. Add environment variable:
   - `REACT_APP_API_URL` = Your backend URL
8. Deploy

### 3. Update Backend CORS

After deploying frontend, update `CMS/backend/server.js`:

```javascript
const cors = require('cors');

app.use(cors({
  origin: [
    'http://localhost:3000',
    'https://your-frontend-url.vercel.app' // Add your frontend URL
  ],
  credentials: true
}));
```

Redeploy backend after this change.

## Quick Deployment Checklist

- [ ] Backend deployed with all environment variables
- [ ] MongoDB Atlas connection working
- [ ] Cloudinary credentials added
- [ ] Frontend deployed with correct API URL
- [ ] CORS updated in backend
- [ ] Test login/register
- [ ] Test complaint creation with image upload
- [ ] Test image preview
- [ ] Test all three dashboards (Student/Staff/Admin)

## Free Hosting Options

| Service | Backend | Frontend | Database | File Storage |
|---------|---------|----------|----------|--------------|
| Railway | ✅ Free tier | ❌ | ❌ | ❌ |
| Render | ✅ Free tier | ✅ Static | ❌ | ❌ |
| Vercel | ❌ | ✅ Free | ❌ | ❌ |
| Netlify | ❌ | ✅ Free | ❌ | ❌ |
| MongoDB Atlas | ❌ | ❌ | ✅ Free 512MB | ❌ |
| Cloudinary | ❌ | ❌ | ❌ | ✅ Free 25GB |

**Recommended Stack:**
- Backend: Railway (free)
- Frontend: Vercel (free)
- Database: MongoDB Atlas (free) ✅ Already configured
- Files: Cloudinary (free) ✅ Already configured

## Environment Variables Summary

### Required for Backend:
- `PORT` - Server port (5000)
- `MONGODB_URI` - MongoDB connection string ✅ Configured
- `JWT_SECRET` - Secret key for JWT tokens
- `NODE_ENV` - Environment (production)
- `CLOUDINARY_CLOUD_NAME` - Cloudinary cloud name ✅ Configured
- `CLOUDINARY_API_KEY` - Cloudinary API key ✅ Configured
- `CLOUDINARY_API_SECRET` - Cloudinary API secret ✅ Configured

### Required for Frontend:
- `REACT_APP_API_URL` - Backend API URL

## Testing After Deployment

1. Visit your frontend URL
2. Register a new account
3. Login with credentials
4. Create a complaint with an image
5. Check if image appears in Cloudinary dashboard
6. Click on image to test preview modal
7. Test all CRUD operations

## Troubleshooting

**CORS Error:**
- Update backend CORS to include frontend URL
- Redeploy backend

**API Connection Failed:**
- Check `REACT_APP_API_URL` in frontend
- Ensure backend is running
- Check backend logs

**Image Upload Failed:**
- Verify Cloudinary credentials
- Check backend logs for errors
- Ensure file size < 5MB

**MongoDB Connection Error:**
- Check MongoDB Atlas IP whitelist (allow all: 0.0.0.0/0)
- Verify connection string
- Check database user permissions

## Support

If you encounter issues:
1. Check browser console for errors
2. Check backend logs in hosting platform
3. Verify all environment variables are set
4. Test API endpoints directly using Postman
