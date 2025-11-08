# 🚀 Complete Deployment Guide: GitHub → Render → Vercel

## 📋 Prerequisites
- GitHub account
- Render account (free): https://render.com
- Vercel account (free): https://vercel.com
- MongoDB Atlas (already configured ✅)
- Cloudinary (already configured ✅)

---

## Part 1: Push to GitHub

### Step 1: Create .gitignore files

First, ensure you have proper .gitignore files to avoid pushing sensitive data.

**Check if `CMS/.gitignore` exists and contains:**
```
node_modules/
.env
.DS_Store
*.log
```

**Check if `CMS/backend/.gitignore` exists and contains:**
```
node_modules/
.env
uploads/
*.log
```

**Check if `CMS/frontend/.gitignore` exists and contains:**
```
node_modules/
build/
.env.local
.env.development.local
.env.test.local
.env.production.local
.DS_Store
```

### Step 2: Initialize Git Repository

Open terminal in the `CMS` folder and run:

```bash
git init
git add .
git commit -m "Initial commit: MERN Complaint Management System"
```

### Step 3: Create GitHub Repository

1. Go to https://github.com
2. Click the **+** icon → **New repository**
3. Repository name: `complaint-management-system` (or your choice)
4. Description: "MERN Stack Complaint Management System with Cloudinary"
5. Choose **Public** or **Private**
6. **DO NOT** initialize with README (we already have code)
7. Click **Create repository**

### Step 4: Push to GitHub

Copy the commands from GitHub (they'll look like this):

```bash
git remote add origin https://github.com/YOUR_USERNAME/complaint-management-system.git
git branch -M main
git push -u origin main
```

✅ Your code is now on GitHub!

---

## Part 2: Deploy Backend to Render

### Step 1: Create Render Account
1. Go to https://render.com
2. Sign up with GitHub (recommended)
3. Authorize Render to access your repositories

### Step 2: Create New Web Service

1. Click **New +** → **Web Service**
2. Connect your GitHub repository
3. Select `complaint-management-system` repository
4. Click **Connect**

### Step 3: Configure Web Service

Fill in the following settings:

**Basic Settings:**
- **Name**: `complaint-management-backend` (or your choice)
- **Region**: Choose closest to you
- **Branch**: `main`
- **Root Directory**: `backend`
- **Runtime**: `Node`
- **Build Command**: `npm install`
- **Start Command**: `npm start`

**Instance Type:**
- Select **Free** (0.1 CPU, 512 MB RAM)

### Step 4: Add Environment Variables

Scroll down to **Environment Variables** section and add these:

Click **Add Environment Variable** for each:

| Key | Value |
|-----|-------|
| `PORT` | `5000` |
| `MONGODB_URI` | `mongodb+srv://satyaa:satyaa14@cluster0.kwdu6qx.mongodb.net/complaint_management` |
| `JWT_SECRET` | `complaint_management_secret_key_2024_change_in_production` |
| `NODE_ENV` | `production` |
| `CLOUDINARY_CLOUD_NAME` | `dv8vaseur` |
| `CLOUDINARY_API_KEY` | `717732584243594` |
| `CLOUDINARY_API_SECRET` | `94w0MbskCQzyv_DHDODl5X6M8aM` |
| `ADMIN_REGISTRATION_KEY` | `ADMIN2024SECRET` |
| `STAFF_REGISTRATION_KEY` | `STAFF2024SECRET` |

### Step 5: Deploy

1. Click **Create Web Service**
2. Wait 3-5 minutes for deployment
3. You'll see logs showing the build process
4. Once you see "✅ MongoDB Connected" and "🚀 Server running on port 5000", it's ready!

### Step 6: Copy Your Backend URL

At the top of the page, you'll see your URL:
```
https://complaint-management-backend.onrender.com
```

**📝 SAVE THIS URL - You'll need it for frontend!**

### Step 7: Update CORS in Backend

⚠️ **IMPORTANT:** Before deploying frontend, we need to update CORS.

1. Open `CMS/backend/server.js` in your code editor
2. Find the CORS configuration (around line 15-20)
3. Update it to:

```javascript
const cors = require('cors');

app.use(cors({
  origin: [
    'http://localhost:3000',
    'https://your-frontend-url.vercel.app' // We'll update this after Vercel deployment
  ],
  credentials: true
}));
```

4. For now, you can use `'*'` to allow all origins temporarily:

```javascript
app.use(cors({
  origin: '*'
}));
```

5. Commit and push changes:

```bash
git add .
git commit -m "Update CORS for production"
git push
```

6. Render will automatically redeploy (takes 2-3 minutes)

---

## Part 3: Deploy Frontend to Vercel

### Step 1: Create Vercel Account
1. Go to https://vercel.com
2. Sign up with GitHub (recommended)
3. Authorize Vercel

### Step 2: Import Project

1. Click **Add New...** → **Project**
2. Import your GitHub repository: `complaint-management-system`
3. Click **Import**

### Step 3: Configure Project

**Framework Preset:**
- Vercel should auto-detect: **Create React App** ✅

**Root Directory:**
- Click **Edit** next to Root Directory
- Select `frontend` folder
- Click **Continue**

**Build Settings:**
- Build Command: `npm run build` (auto-filled)
- Output Directory: `build` (auto-filled)
- Install Command: `npm install` (auto-filled)

### Step 4: Add Environment Variables

Click **Environment Variables** section:

| Name | Value |
|------|-------|
| `REACT_APP_API_URL` | `https://complaint-management-backend.onrender.com` |

⚠️ **Replace with YOUR actual Render backend URL from Part 2, Step 6!**

### Step 5: Deploy

1. Click **Deploy**
2. Wait 2-3 minutes for build
3. You'll see "🎉 Congratulations!" when done
4. Click **Visit** to see your live app!

### Step 6: Copy Your Frontend URL

Your frontend URL will be something like:
```
https://complaint-management-system.vercel.app
```

---

## Part 4: Final Configuration

### Step 1: Update Backend CORS with Frontend URL

1. Open `CMS/backend/server.js`
2. Update CORS to include your Vercel URL:

```javascript
app.use(cors({
  origin: [
    'http://localhost:3000',
    'https://complaint-management-system.vercel.app' // Your actual Vercel URL
  ],
  credentials: true
}));
```

3. Commit and push:

```bash
git add .
git commit -m "Add Vercel URL to CORS"
git push
```

4. Render will auto-redeploy

### Step 2: Configure MongoDB Atlas IP Whitelist

1. Go to https://cloud.mongodb.com
2. Click on your cluster
3. Click **Network Access** (left sidebar)
4. Click **Add IP Address**
5. Click **Allow Access from Anywhere** (0.0.0.0/0)
6. Click **Confirm**

This allows Render to connect to your database.

---

## Part 5: Testing Your Deployment

### Test Checklist:

1. **Visit your Vercel URL**
   - ✅ Landing page loads

2. **Register a new account**
   - ✅ Registration works
   - ✅ Redirects to appropriate dashboard

3. **Login**
   - ✅ Login works
   - ✅ JWT token stored

4. **Create a complaint (Student)**
   - ✅ Form submission works
   - ✅ Upload an image
   - ✅ Complaint appears in list

5. **Check image**
   - ✅ Click on attachment
   - ✅ Image preview modal opens
   - ✅ Image loads from Cloudinary

6. **Test Staff Dashboard**
   - ✅ Can view assigned complaints
   - ✅ Can update status
   - ✅ Can add feedback

7. **Test Admin Dashboard**
   - ✅ Can see all complaints
   - ✅ Charts display correctly
   - ✅ Can assign complaints
   - ✅ Can delete complaints

---

## 🎉 Your App is Live!

**Frontend URL:** `https://your-app.vercel.app`
**Backend URL:** `https://your-backend.onrender.com`

### Share Your Project:
- Frontend: Share Vercel URL with users
- GitHub: Share repository link
- Demo Accounts: Create test accounts for demo

---

## 📊 Monitoring & Logs

### Render (Backend):
- Dashboard → Your Service → **Logs** tab
- See real-time server logs
- Monitor API requests

### Vercel (Frontend):
- Dashboard → Your Project → **Deployments**
- See build logs
- Monitor performance

### MongoDB Atlas:
- Dashboard → **Metrics** tab
- Monitor database usage
- See connection stats

### Cloudinary:
- Dashboard → **Media Library**
- See uploaded images
- Monitor storage usage

---

## 🔄 Making Updates

### Update Code:

```bash
# Make your changes
git add .
git commit -m "Your update message"
git push
```

**Automatic Deployments:**
- ✅ Render: Auto-deploys on push (2-3 min)
- ✅ Vercel: Auto-deploys on push (1-2 min)

---

## ⚠️ Troubleshooting

### Issue: "Failed to fetch" error

**Solution:**
1. Check backend is running (visit backend URL)
2. Check CORS configuration
3. Verify `REACT_APP_API_URL` in Vercel

### Issue: "MongoDB connection failed"

**Solution:**
1. Check MongoDB Atlas IP whitelist (0.0.0.0/0)
2. Verify `MONGODB_URI` in Render
3. Check MongoDB Atlas user permissions

### Issue: "Image upload failed"

**Solution:**
1. Verify Cloudinary credentials in Render
2. Check file size < 5MB
3. Check backend logs in Render

### Issue: "CORS error"

**Solution:**
1. Add Vercel URL to backend CORS
2. Redeploy backend
3. Clear browser cache

### Issue: Render service sleeping (free tier)

**Note:** Free tier services sleep after 15 minutes of inactivity
- First request after sleep takes 30-60 seconds
- Upgrade to paid tier for always-on service

---

## 💰 Cost Breakdown

| Service | Plan | Cost | Limits |
|---------|------|------|--------|
| Render | Free | $0 | 750 hours/month, sleeps after 15 min |
| Vercel | Hobby | $0 | 100 GB bandwidth, unlimited projects |
| MongoDB Atlas | Free | $0 | 512 MB storage |
| Cloudinary | Free | $0 | 25 GB storage, 25 GB bandwidth |
| **Total** | | **$0/month** | Perfect for portfolio/demo |

---

## 🎓 Demo Accounts

Create these accounts for demo purposes:

**Admin:**
- Email: admin@college.edu
- Password: admin123

**Staff:**
- Email: staff@college.edu
- Password: staff123

**Student:**
- Email: student@college.edu
- Password: student123

---

## 📱 Custom Domain (Optional)

### Vercel:
1. Buy domain (Namecheap, GoDaddy, etc.)
2. Vercel Dashboard → Your Project → **Settings** → **Domains**
3. Add your domain
4. Update DNS records as instructed

### Render:
1. Render Dashboard → Your Service → **Settings** → **Custom Domain**
2. Add your domain
3. Update DNS records

---

## 🔒 Security Recommendations

Before going to production:

1. **Change JWT Secret:**
   - Generate strong secret: `openssl rand -base64 32`
   - Update in Render environment variables

2. **Restrict CORS:**
   - Remove `'*'` from CORS
   - Only allow your Vercel domain

3. **Environment Variables:**
   - Never commit `.env` files
   - Use different credentials for production

4. **MongoDB:**
   - Create separate production database
   - Use strong passwords
   - Restrict IP access if possible

---

## 📞 Support & Resources

- **Render Docs:** https://render.com/docs
- **Vercel Docs:** https://vercel.com/docs
- **MongoDB Atlas Docs:** https://docs.atlas.mongodb.com
- **Cloudinary Docs:** https://cloudinary.com/documentation

---

## ✅ Deployment Complete!

Your MERN Complaint Management System is now live and accessible worldwide! 🌍

**Next Steps:**
- Share your project URL
- Add to your portfolio
- Create demo video
- Write blog post about your project

Good luck! 🚀
