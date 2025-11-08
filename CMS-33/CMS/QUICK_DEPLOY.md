# ⚡ Quick Deployment Reference

## 🔑 Environment Variables

### Backend (Render)
```
PORT=5000
MONGODB_URI=mongodb+srv://satyaa:satyaa14@cluster0.kwdu6qx.mongodb.net/complaint_management
JWT_SECRET=complaint_management_secret_key_2024_change_in_production
NODE_ENV=production
CLOUDINARY_CLOUD_NAME=dv8vaseur
CLOUDINARY_API_KEY=717732584243594
CLOUDINARY_API_SECRET=94w0MbskCQzyv_DHDODl5X6M8aM
ADMIN_REGISTRATION_KEY=ADMIN2024SECRET
STAFF_REGISTRATION_KEY=STAFF2024SECRET
```

### Frontend (Vercel)
```
REACT_APP_API_URL=https://your-backend.onrender.com
```

---

## 📝 Render Configuration

**Root Directory:** `backend`
**Build Command:** `npm install`
**Start Command:** `npm start`

---

## 📝 Vercel Configuration

**Root Directory:** `frontend`
**Framework:** Create React App
**Build Command:** `npm run build`
**Output Directory:** `build`

---

## ✅ Post-Deployment Checklist

1. [ ] Backend deployed on Render
2. [ ] Copy backend URL
3. [ ] Update `REACT_APP_API_URL` in Vercel
4. [ ] Frontend deployed on Vercel
5. [ ] Copy frontend URL
6. [ ] Update CORS in `backend/server.js`:
   ```javascript
   const allowedOrigins = [
     'http://localhost:3000',
     'https://your-app.vercel.app' // Your Vercel URL
   ];
   ```
7. [ ] Push changes to GitHub
8. [ ] MongoDB Atlas IP whitelist: 0.0.0.0/0
9. [ ] Test registration
10. [ ] Test login
11. [ ] Test complaint creation with image
12. [ ] Test image preview

---

## 🔗 Important URLs

**GitHub Repo:** `https://github.com/YOUR_USERNAME/complaint-management-system`
**Backend (Render):** `https://your-backend.onrender.com`
**Frontend (Vercel):** `https://your-app.vercel.app`
**MongoDB Atlas:** `https://cloud.mongodb.com`
**Cloudinary:** `https://cloudinary.com/console`

---

## 🐛 Quick Fixes

**CORS Error:**
```javascript
// backend/server.js - Add your Vercel URL
const allowedOrigins = [
  'http://localhost:3000',
  'https://your-app.vercel.app'
];
```

**MongoDB Connection Error:**
- MongoDB Atlas → Network Access → Add IP: 0.0.0.0/0

**API Not Found:**
- Check `REACT_APP_API_URL` in Vercel
- Must include `https://` and no trailing slash

**Image Upload Failed:**
- Verify Cloudinary credentials in Render
- Check backend logs

---

## 🔄 Update Deployment

```bash
git add .
git commit -m "Update message"
git push
```

Both Render and Vercel auto-deploy! ✨
