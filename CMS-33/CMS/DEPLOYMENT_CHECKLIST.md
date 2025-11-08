# ✅ Deployment Checklist

Use this checklist to ensure smooth deployment from GitHub to Render and Vercel.

---

## 📋 Pre-Deployment

### Code Preparation
- [ ] All features working locally
- [ ] No console errors in browser
- [ ] Backend running on port 5000
- [ ] Frontend running on port 3000
- [ ] MongoDB Atlas connected
- [ ] Cloudinary working (test image upload)
- [ ] All environment variables in `.env` files

### Git & GitHub
- [ ] `.gitignore` files in place (backend, frontend, root)
- [ ] `.env` files NOT committed (check .gitignore)
- [ ] All changes committed
- [ ] GitHub repository created
- [ ] Code pushed to GitHub

---

## 🔧 Backend Deployment (Render)

### Setup
- [ ] Render account created
- [ ] GitHub connected to Render
- [ ] New Web Service created
- [ ] Repository selected

### Configuration
- [ ] Root Directory: `backend`
- [ ] Build Command: `npm install`
- [ ] Start Command: `npm start`
- [ ] Instance Type: Free

### Environment Variables (7 total)
- [ ] `PORT` = `5000`
- [ ] `MONGODB_URI` = `mongodb+srv://satyaa:satyaa14@cluster0.kwdu6qx.mongodb.net/complaint_management`
- [ ] `JWT_SECRET` = `complaint_management_secret_key_2024_change_in_production`
- [ ] `NODE_ENV` = `production`
- [ ] `CLOUDINARY_CLOUD_NAME` = `dv8vaseur`
- [ ] `CLOUDINARY_API_KEY` = `717732584243594`
- [ ] `CLOUDINARY_API_SECRET` = `94w0MbskCQzyv_DHDODl5X6M8aM`

### Deployment
- [ ] Click "Create Web Service"
- [ ] Wait for deployment (3-5 minutes)
- [ ] Check logs for "✅ MongoDB Connected"
- [ ] Check logs for "🚀 Server running on port 5000"
- [ ] Copy backend URL: `https://______.onrender.com`
- [ ] Test backend URL in browser (should see Cannot GET /)

---

## 🎨 Frontend Deployment (Vercel)

### Setup
- [ ] Vercel account created
- [ ] GitHub connected to Vercel
- [ ] Project imported
- [ ] Repository selected

### Configuration
- [ ] Root Directory: `frontend`
- [ ] Framework: Create React App (auto-detected)
- [ ] Build Command: `npm run build`
- [ ] Output Directory: `build`

### Environment Variables (1 total)
- [ ] `REACT_APP_API_URL` = `https://your-backend.onrender.com` (YOUR actual URL!)

### Deployment
- [ ] Click "Deploy"
- [ ] Wait for build (2-3 minutes)
- [ ] Check for "🎉 Congratulations!"
- [ ] Click "Visit" to see live site
- [ ] Copy frontend URL: `https://______.vercel.app`

---

## 🔗 Post-Deployment Configuration

### Update Backend CORS
- [ ] Open `CMS/backend/server.js`
- [ ] Find `allowedOrigins` array
- [ ] Add your Vercel URL:
  ```javascript
  const allowedOrigins = [
    'http://localhost:3000',
    'https://your-app.vercel.app' // Your actual Vercel URL
  ];
  ```
- [ ] Save file
- [ ] Commit: `git add . && git commit -m "Add Vercel URL to CORS"`
- [ ] Push: `git push`
- [ ] Wait for Render auto-redeploy (2-3 minutes)

### MongoDB Atlas Configuration
- [ ] Login to MongoDB Atlas
- [ ] Go to Network Access
- [ ] Click "Add IP Address"
- [ ] Click "Allow Access from Anywhere" (0.0.0.0/0)
- [ ] Click "Confirm"

---

## 🧪 Testing Deployment

### Basic Tests
- [ ] Visit frontend URL
- [ ] Landing page loads correctly
- [ ] No console errors (F12)
- [ ] Images and styles load

### Authentication Tests
- [ ] Click "Get Started" or "Login"
- [ ] Register new account
  - [ ] Name, email, password fields work
  - [ ] Role selection works
  - [ ] Submit button works
  - [ ] Redirects to dashboard
- [ ] Logout works
- [ ] Login with same credentials
  - [ ] Redirects to correct dashboard

### Student Dashboard Tests
- [ ] Statistics cards display
- [ ] Click "New Complaint"
- [ ] Fill complaint form
  - [ ] Title field works
  - [ ] Description field works
  - [ ] Category dropdown works
  - [ ] Priority dropdown works
  - [ ] File upload works (select an image)
- [ ] Submit complaint
- [ ] Complaint appears in list
- [ ] Click on attachment
- [ ] Image preview modal opens
- [ ] Image loads from Cloudinary
- [ ] Close modal works

### Staff Dashboard Tests (if you have staff account)
- [ ] Login as staff
- [ ] See assigned complaints
- [ ] Click "Update Status"
- [ ] Change status
- [ ] Add feedback
- [ ] Submit update
- [ ] Changes reflect immediately

### Admin Dashboard Tests (if you have admin account)
- [ ] Login as admin
- [ ] See all complaints
- [ ] Charts display correctly
- [ ] Click "Assign/Edit"
- [ ] Assign to staff member
- [ ] Update priority
- [ ] Submit changes
- [ ] Delete complaint works

### Image Upload Tests
- [ ] Upload JPG image ✅
- [ ] Upload PNG image ✅
- [ ] Upload PDF (should work)
- [ ] Check Cloudinary dashboard for uploaded files
- [ ] Verify image URLs start with `https://res.cloudinary.com/`

---

## 🐛 Troubleshooting

### If frontend shows "Failed to fetch" or "Network Error"

**Check:**
- [ ] Backend is running (visit backend URL)
- [ ] `REACT_APP_API_URL` is correct in Vercel
- [ ] CORS includes Vercel URL in backend
- [ ] No typos in URLs (no trailing slash)

**Fix:**
1. Verify `REACT_APP_API_URL` in Vercel settings
2. Update CORS in backend/server.js
3. Push changes to GitHub
4. Wait for auto-redeploy

### If MongoDB connection fails

**Check:**
- [ ] MongoDB Atlas IP whitelist includes 0.0.0.0/0
- [ ] `MONGODB_URI` is correct in Render
- [ ] MongoDB user has read/write permissions

**Fix:**
1. MongoDB Atlas → Network Access → Add IP: 0.0.0.0/0
2. Check Render logs for specific error
3. Verify connection string

### If image upload fails

**Check:**
- [ ] Cloudinary credentials correct in Render
- [ ] File size < 5MB
- [ ] File type is allowed (jpg, png, pdf, doc, docx)

**Fix:**
1. Verify all 3 Cloudinary env vars in Render
2. Check backend logs in Render
3. Test with smaller image

### If Render service is sleeping

**Note:** Free tier sleeps after 15 minutes of inactivity
- [ ] First request takes 30-60 seconds to wake up
- [ ] This is normal for free tier
- [ ] Upgrade to paid tier for always-on

---

## 📊 Monitoring

### Daily Checks
- [ ] Visit frontend URL - loads quickly?
- [ ] Test login - works?
- [ ] Create test complaint - works?

### Weekly Checks
- [ ] Check Render logs for errors
- [ ] Check Vercel analytics
- [ ] Check MongoDB Atlas metrics
- [ ] Check Cloudinary storage usage

### Monthly Checks
- [ ] Review free tier limits
- [ ] Check for security updates
- [ ] Update dependencies if needed

---

## 📝 Important URLs to Save

Write down your URLs here:

**GitHub Repository:**
```
https://github.com/YOUR_USERNAME/complaint-management-system
```

**Backend (Render):**
```
https://______.onrender.com
```

**Frontend (Vercel):**
```
https://______.vercel.app
```

**MongoDB Atlas:**
```
https://cloud.mongodb.com
```

**Cloudinary:**
```
https://cloudinary.com/console
```

---

## 🎉 Success Criteria

Your deployment is successful when:

- ✅ Frontend loads without errors
- ✅ Can register new account
- ✅ Can login successfully
- ✅ Can create complaint
- ✅ Can upload image
- ✅ Image preview works
- ✅ Image stored in Cloudinary
- ✅ Data stored in MongoDB Atlas
- ✅ All dashboards work
- ✅ No console errors
- ✅ Mobile responsive

---

## 🚀 Next Steps After Deployment

- [ ] Share project URL with friends/portfolio
- [ ] Add project to LinkedIn
- [ ] Add project to resume
- [ ] Create demo video
- [ ] Write blog post about project
- [ ] Add custom domain (optional)
- [ ] Create demo accounts for showcase
- [ ] Take screenshots for portfolio
- [ ] Star your own repo on GitHub 😄

---

## 💡 Tips

1. **Keep URLs handy** - Save all URLs in a note
2. **Check logs** - Render and Vercel have great logging
3. **Test thoroughly** - Test all features after deployment
4. **Monitor usage** - Keep eye on free tier limits
5. **Update regularly** - Push updates to keep project fresh
6. **Document issues** - Note any problems for future reference

---

## 📞 Need Help?

If stuck, check these in order:

1. ✅ This checklist - did you miss a step?
2. ✅ [GITHUB_TO_DEPLOYMENT.md](GITHUB_TO_DEPLOYMENT.md) - detailed guide
3. ✅ [QUICK_DEPLOY.md](QUICK_DEPLOY.md) - quick reference
4. ✅ Browser console (F12) - check for errors
5. ✅ Render logs - check backend errors
6. ✅ Vercel logs - check build errors

---

## ✅ Final Checklist

Before calling it done:

- [ ] All tests passed
- [ ] No errors in console
- [ ] No errors in Render logs
- [ ] Images upload and display
- [ ] All roles work (Student, Staff, Admin)
- [ ] Mobile responsive
- [ ] URLs saved
- [ ] README updated with live URLs
- [ ] Project added to portfolio

---

**🎉 Congratulations! Your app is live!** 🎉

Share it with the world! 🌍
