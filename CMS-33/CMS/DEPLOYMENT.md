# 🚀 Deployment Guide

## Overview

This guide covers deploying your Complaint Management System to production.

---

## 📋 Pre-Deployment Checklist

### Security
- [ ] Change JWT_SECRET to strong random string
- [ ] Use MongoDB Atlas (not local MongoDB)
- [ ] Enable HTTPS
- [ ] Set NODE_ENV=production
- [ ] Remove console.logs from production code
- [ ] Add rate limiting
- [ ] Enable CORS only for your domain

### Code
- [ ] Test all features locally
- [ ] Fix all warnings
- [ ] Optimize images
- [ ] Remove unused dependencies
- [ ] Update README with production URLs

### Database
- [ ] Backup local database
- [ ] Create MongoDB Atlas cluster
- [ ] Set up database indexes
- [ ] Create admin user

---

## 🗄️ MongoDB Atlas Setup

### 1. Create Account
1. Go to https://www.mongodb.com/cloud/atlas
2. Sign up for free account
3. Create organization

### 2. Create Cluster
1. Click "Build a Cluster"
2. Choose FREE tier (M0)
3. Select region closest to your users
4. Click "Create Cluster" (takes 3-5 minutes)

### 3. Configure Access
1. **Database Access:**
   - Click "Database Access"
   - Add new database user
   - Choose password authentication
   - Save username and password
   - Set role to "Read and write to any database"

2. **Network Access:**
   - Click "Network Access"
   - Add IP Address
   - Choose "Allow access from anywhere" (0.0.0.0/0)
   - Or add specific IPs for better security

### 4. Get Connection String
1. Click "Connect" on your cluster
2. Choose "Connect your application"
3. Copy connection string
4. Replace `<password>` with your password
5. Replace `<dbname>` with `complaint_management`

Example:
```
mongodb+srv://username:password@cluster0.xxxxx.mongodb.net/complaint_management?retryWrites=true&w=majority
```

---

## 🎨 Frontend Deployment (Vercel)

### Option 1: Vercel (Recommended)

#### 1. Prepare Frontend
```bash
cd frontend

# Create production build
npm run build

# Test build locally
npx serve -s build
```

#### 2. Deploy to Vercel
```bash
# Install Vercel CLI
npm install -g vercel

# Login
vercel login

# Deploy
vercel

# Follow prompts:
# - Set up and deploy? Yes
# - Which scope? Your account
# - Link to existing project? No
# - Project name? complaint-management-frontend
# - Directory? ./
# - Override settings? No
```

#### 3. Configure Environment Variables
1. Go to Vercel dashboard
2. Select your project
3. Go to Settings → Environment Variables
4. Add:
   - `REACT_APP_API_URL` = Your backend URL

#### 4. Deploy to Production
```bash
vercel --prod
```

### Option 2: Netlify

#### 1. Build Frontend
```bash
cd frontend
npm run build
```

#### 2. Deploy
1. Go to https://app.netlify.com
2. Drag and drop `build` folder
3. Or connect GitHub repo

#### 3. Configure
- Build command: `npm run build`
- Publish directory: `build`
- Add environment variables in Site Settings

---

## ⚙️ Backend Deployment (Railway)

### Option 1: Railway (Recommended)

#### 1. Prepare Backend
Create `backend/.env.production`:
```env
PORT=5000
MONGODB_URI=your_atlas_connection_string
JWT_SECRET=your_super_secret_production_key_min_32_chars
NODE_ENV=production
```

#### 2. Update CORS
Edit `backend/server.js`:
```javascript
const cors = require('cors');

const corsOptions = {
  origin: process.env.NODE_ENV === 'production' 
    ? 'https://your-frontend-url.vercel.app'
    : 'http://localhost:3000',
  credentials: true
};

app.use(cors(corsOptions));
```

#### 3. Deploy to Railway
1. Go to https://railway.app
2. Sign up with GitHub
3. Click "New Project"
4. Choose "Deploy from GitHub repo"
5. Select your repository
6. Choose `backend` folder

#### 4. Configure Environment Variables
In Railway dashboard:
- Add all variables from `.env.production`
- Railway auto-detects Node.js and runs `npm start`

#### 5. Get URL
- Railway provides a URL like: `https://your-app.railway.app`
- Use this as your API URL

### Option 2: Heroku

#### 1. Install Heroku CLI
```bash
# Download from https://devcenter.heroku.com/articles/heroku-cli
```

#### 2. Login and Create App
```bash
heroku login
cd backend
heroku create complaint-management-api
```

#### 3. Set Environment Variables
```bash
heroku config:set MONGODB_URI="your_atlas_connection_string"
heroku config:set JWT_SECRET="your_secret_key"
heroku config:set NODE_ENV=production
```

#### 4. Deploy
```bash
git init
git add .
git commit -m "Initial commit"
git push heroku main
```

### Option 3: Render

#### 1. Create Account
Go to https://render.com

#### 2. New Web Service
1. Click "New +"
2. Choose "Web Service"
3. Connect GitHub repo
4. Configure:
   - Name: complaint-management-api
   - Environment: Node
   - Build Command: `npm install`
   - Start Command: `npm start`
   - Root Directory: `backend`

#### 3. Add Environment Variables
In Render dashboard, add:
- `MONGODB_URI`
- `JWT_SECRET`
- `NODE_ENV=production`

---

## 🔗 Connect Frontend to Backend

### Update Frontend API URL

#### Option 1: Environment Variable
Create `frontend/.env.production`:
```env
REACT_APP_API_URL=https://your-backend-url.railway.app
```

Update `frontend/src/context/AuthContext.js` and `ComplaintContext.js`:
```javascript
import axios from 'axios';

axios.defaults.baseURL = process.env.REACT_APP_API_URL || 'http://localhost:5000';
```

#### Option 2: Config File
Create `frontend/src/config.js`:
```javascript
export const API_URL = process.env.REACT_APP_API_URL || 
  (process.env.NODE_ENV === 'production' 
    ? 'https://your-backend-url.railway.app'
    : 'http://localhost:5000');
```

Use in contexts:
```javascript
import { API_URL } from '../config';
axios.defaults.baseURL = API_URL;
```

---

## 🔒 Production Security

### 1. Update CORS
```javascript
// backend/server.js
const allowedOrigins = [
  'https://your-frontend.vercel.app',
  'https://your-custom-domain.com'
];

app.use(cors({
  origin: function(origin, callback) {
    if (!origin || allowedOrigins.indexOf(origin) !== -1) {
      callback(null, true);
    } else {
      callback(new Error('Not allowed by CORS'));
    }
  },
  credentials: true
}));
```

### 2. Add Rate Limiting
```bash
cd backend
npm install express-rate-limit
```

```javascript
// backend/server.js
const rateLimit = require('express-rate-limit');

const limiter = rateLimit({
  windowMs: 15 * 60 * 1000, // 15 minutes
  max: 100 // limit each IP to 100 requests per windowMs
});

app.use('/api/', limiter);
```

### 3. Add Helmet
```bash
npm install helmet
```

```javascript
// backend/server.js
const helmet = require('helmet');
app.use(helmet());
```

### 4. Environment Variables
Never commit `.env` files!

Create `.env.example`:
```env
PORT=5000
MONGODB_URI=your_mongodb_connection_string
JWT_SECRET=your_jwt_secret_key
NODE_ENV=development
```

---

## 🌐 Custom Domain (Optional)

### For Frontend (Vercel)
1. Go to Vercel dashboard
2. Select project → Settings → Domains
3. Add your domain
4. Update DNS records as instructed

### For Backend (Railway)
1. Go to Railway dashboard
2. Select project → Settings
3. Add custom domain
4. Update DNS CNAME record

---

## 📊 Monitoring

### Backend Monitoring
```javascript
// backend/server.js
app.get('/health', (req, res) => {
  res.json({ 
    status: 'OK', 
    timestamp: new Date(),
    uptime: process.uptime()
  });
});
```

### Error Tracking
Consider adding:
- Sentry (https://sentry.io)
- LogRocket (https://logrocket.com)

---

## 🧪 Testing Production

### 1. Test Authentication
- Register new user
- Login
- Check token in localStorage
- Test protected routes

### 2. Test CRUD Operations
- Create complaint
- Update complaint
- Delete complaint
- Upload files

### 3. Test Roles
- Test as Student
- Test as Staff
- Test as Admin

### 4. Test Responsive Design
- Mobile view
- Tablet view
- Desktop view

---

## 🔄 CI/CD (Optional)

### GitHub Actions

Create `.github/workflows/deploy.yml`:
```yaml
name: Deploy

on:
  push:
    branches: [ main ]

jobs:
  deploy-frontend:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - name: Deploy to Vercel
        uses: amondnet/vercel-action@v20
        with:
          vercel-token: ${{ secrets.VERCEL_TOKEN }}
          vercel-org-id: ${{ secrets.ORG_ID }}
          vercel-project-id: ${{ secrets.PROJECT_ID }}
          working-directory: ./frontend

  deploy-backend:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - name: Deploy to Railway
        # Add Railway deployment steps
```

---

## 📝 Post-Deployment

### 1. Create Admin User
Use MongoDB Compass or shell:
```javascript
use complaint_management

db.users.insertOne({
  name: "Admin User",
  email: "admin@yourdomain.com",
  password: "$2a$10$hashedPasswordHere", // Use bcrypt to hash
  role: "admin",
  department: "Administration",
  isActive: true,
  createdAt: new Date(),
  updatedAt: new Date()
})
```

### 2. Test Everything
- [ ] Registration works
- [ ] Login works
- [ ] Student can create complaints
- [ ] Staff can update complaints
- [ ] Admin can assign complaints
- [ ] File uploads work
- [ ] Charts display correctly
- [ ] Mobile responsive

### 3. Update Documentation
- Update README with production URLs
- Document any production-specific setup
- Add deployment date and version

---

## 🐛 Troubleshooting Production

### Issue: CORS Error
- Check backend CORS configuration
- Verify frontend URL in allowed origins
- Check browser console for exact error

### Issue: 502 Bad Gateway
- Check backend is running
- Check environment variables
- Check MongoDB connection
- Check backend logs

### Issue: Files Not Uploading
- Check file size limits
- Check storage configuration
- Check file permissions
- Consider using cloud storage (AWS S3, Cloudinary)

### Issue: Slow Performance
- Enable MongoDB indexes
- Optimize images
- Add caching
- Use CDN for static files

---

## 🎯 Production Checklist

Before going live:
- [ ] MongoDB Atlas configured
- [ ] Backend deployed and running
- [ ] Frontend deployed and running
- [ ] Environment variables set
- [ ] CORS configured correctly
- [ ] HTTPS enabled
- [ ] Admin user created
- [ ] All features tested
- [ ] Mobile responsive verified
- [ ] Error handling tested
- [ ] Security measures in place
- [ ] Monitoring set up
- [ ] Backup strategy in place
- [ ] Documentation updated

---

## 🚀 You're Live!

Your Complaint Management System is now in production!

**Frontend:** https://your-app.vercel.app
**Backend:** https://your-api.railway.app

Share it with your users and enjoy! 🎉

---

## 📚 Additional Resources

- [Vercel Documentation](https://vercel.com/docs)
- [Railway Documentation](https://docs.railway.app)
- [MongoDB Atlas Documentation](https://docs.atlas.mongodb.com)
- [Express.js Production Best Practices](https://expressjs.com/en/advanced/best-practice-performance.html)
- [React Deployment](https://create-react-app.dev/docs/deployment)

---

Good luck with your deployment! 🚀
