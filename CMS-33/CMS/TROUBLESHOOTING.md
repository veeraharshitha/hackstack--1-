# 🔧 Troubleshooting Guide

## Common Issues & Solutions

### 🔴 MongoDB Connection Issues

#### Error: "MongooseServerSelectionError: connect ECONNREFUSED"

**Cause:** MongoDB is not running

**Solutions:**

**Windows:**
```bash
# Start MongoDB service
net start MongoDB

# Check if running
sc query MongoDB
```

**Mac:**
```bash
# Start MongoDB
brew services start mongodb-community

# Check status
brew services list
```

**Linux:**
```bash
# Start MongoDB
sudo systemctl start mongod

# Check status
sudo systemctl status mongod

# Enable auto-start
sudo systemctl enable mongod
```

**Alternative: Use MongoDB Atlas (Cloud)**
1. Go to https://www.mongodb.com/cloud/atlas
2. Create free account
3. Create cluster (free tier)
4. Get connection string
5. Update `backend/.env`:
```env
MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/complaint_management
```

---

### 🔴 Port Already in Use

#### Error: "Port 3000 is already in use"

**Windows:**
```bash
# Find process using port 3000
netstat -ano | findstr :3000

# Kill the process (replace PID with actual number)
taskkill /PID <PID> /F
```

**Mac/Linux:**
```bash
# Find and kill process
lsof -ti:3000 | xargs kill -9
```

#### Error: "Port 5000 is already in use"

**Solution 1: Kill the process**
```bash
# Windows
netstat -ano | findstr :5000
taskkill /PID <PID> /F

# Mac/Linux
lsof -ti:5000 | xargs kill -9
```

**Solution 2: Change port**
Edit `backend/.env`:
```env
PORT=5001
```

---

### 🔴 Module Not Found Errors

#### Error: "Cannot find module 'express'" or similar

**Cause:** Dependencies not installed

**Solution:**
```bash
# Install all dependencies
npm run install-all

# Or manually:
cd backend
npm install

cd ../frontend
npm install
```

#### Error: "Module not found: Can't resolve './components/...'"

**Cause:** File path issue or missing file

**Solution:**
1. Check file exists
2. Check import path spelling
3. Check file extension (.js vs .jsx)
4. Restart development server

---

### 🔴 CORS Errors

#### Error: "Access to XMLHttpRequest blocked by CORS policy"

**Cause:** Backend CORS not configured or frontend proxy issue

**Solution 1: Check backend CORS**
In `backend/server.js`, ensure:
```javascript
app.use(cors());
```

**Solution 2: Check frontend proxy**
In `frontend/package.json`, ensure:
```json
"proxy": "http://localhost:5000"
```

**Solution 3: Restart both servers**
```bash
# Stop both (Ctrl+C)
# Start again
npm run dev
```

---

### 🔴 Authentication Issues

#### Error: "Not authorized, no token"

**Cause:** Token not sent or expired

**Solution:**
1. Logout and login again
2. Clear browser localStorage:
```javascript
// In browser console
localStorage.clear()
```
3. Check token in localStorage:
```javascript
// In browser console
console.log(localStorage.getItem('token'))
```

#### Error: "Invalid credentials"

**Cause:** Wrong email/password or user doesn't exist

**Solution:**
1. Check email spelling
2. Check password
3. Register new account if needed
4. Check MongoDB for user:
```javascript
// In MongoDB shell
use complaint_management
db.users.find({ email: "your@email.com" })
```

---

### 🔴 File Upload Issues

#### Error: "File too large"

**Cause:** File exceeds 5MB limit

**Solution:**
Increase limit in `backend/middleware/upload.js`:
```javascript
const upload = multer({
  storage: storage,
  limits: { fileSize: 10 * 1024 * 1024 }, // 10MB
  fileFilter: fileFilter
});
```

#### Error: "Invalid file type"

**Cause:** File type not allowed

**Solution:**
Add file type in `backend/middleware/upload.js`:
```javascript
const allowedTypes = /jpeg|jpg|png|pdf|doc|docx|txt/;
```

#### Error: "ENOENT: no such file or directory, open 'uploads/...'"

**Cause:** Uploads folder doesn't exist

**Solution:**
```bash
# Create uploads folder
cd backend
mkdir uploads
```

---

### 🔴 React Errors

#### Error: "Cannot read property '...' of undefined"

**Cause:** Trying to access property of undefined object

**Solution:**
Use optional chaining:
```javascript
// Instead of:
complaint.student.name

// Use:
complaint.student?.name
```

#### Error: "Maximum update depth exceeded"

**Cause:** Infinite loop in useEffect

**Solution:**
Add dependency array:
```javascript
// Instead of:
useEffect(() => {
  fetchComplaints();
});

// Use:
useEffect(() => {
  fetchComplaints();
}, []); // Empty array = run once
```

#### Error: "Each child in a list should have a unique 'key' prop"

**Cause:** Missing key in map

**Solution:**
```javascript
// Add key prop
{complaints.map(complaint => (
  <div key={complaint._id}>
    {/* content */}
  </div>
))}
```

---

### 🔴 Build Errors

#### Error: "npm ERR! code ELIFECYCLE"

**Cause:** Build failed

**Solution:**
```bash
# Clear cache
npm cache clean --force

# Delete node_modules and reinstall
rm -rf node_modules package-lock.json
npm install

# Or on Windows:
rmdir /s /q node_modules
del package-lock.json
npm install
```

#### Error: "JavaScript heap out of memory"

**Cause:** Not enough memory for build

**Solution:**
```bash
# Increase Node memory
# Windows:
set NODE_OPTIONS=--max_old_space_size=4096

# Mac/Linux:
export NODE_OPTIONS=--max_old_space_size=4096

# Then build
npm run build
```

---

### 🔴 Environment Variable Issues

#### Error: "process.env.MONGODB_URI is undefined"

**Cause:** .env file not loaded

**Solution:**
1. Check `.env` file exists in `backend` folder
2. Check file name is exactly `.env` (not `.env.txt`)
3. Restart backend server
4. Check dotenv is required:
```javascript
// In server.js
require('dotenv').config();
```

---

### 🔴 Styling Issues

#### Issue: Styles not applying

**Solution:**
1. Check CSS file is imported:
```javascript
import './Component.css';
```
2. Check class name spelling
3. Clear browser cache (Ctrl+Shift+R)
4. Check CSS specificity

#### Issue: Responsive design not working

**Solution:**
1. Check viewport meta tag in `public/index.html`:
```html
<meta name="viewport" content="width=device-width, initial-scale=1" />
```
2. Test in browser DevTools device mode
3. Check media query syntax

---

### 🔴 Database Issues

#### Error: "Duplicate key error"

**Cause:** Trying to create user with existing email

**Solution:**
1. Use different email
2. Or delete existing user:
```javascript
// MongoDB shell
use complaint_management
db.users.deleteOne({ email: "existing@email.com" })
```

#### Issue: Data not updating

**Solution:**
1. Check MongoDB connection
2. Refresh the page
3. Check browser console for errors
4. Check network tab for API calls

---

### 🔴 Performance Issues

#### Issue: App is slow

**Solutions:**
1. Check MongoDB indexes:
```javascript
// In MongoDB shell
db.complaints.createIndex({ student: 1 })
db.complaints.createIndex({ assignedTo: 1 })
db.complaints.createIndex({ status: 1 })
```

2. Optimize images before upload
3. Limit number of complaints shown
4. Add pagination

#### Issue: Charts loading slowly

**Solution:**
Limit data points:
```javascript
// In AdminDashboard.js
const recentComplaints = complaints.slice(0, 10);
```

---

### 🔴 Deployment Issues

#### Issue: App works locally but not in production

**Solutions:**
1. Check environment variables are set
2. Check MongoDB connection string
3. Check CORS settings for production domain
4. Check build folder is deployed
5. Check server logs for errors

#### Issue: API calls failing in production

**Solution:**
Update API base URL:
```javascript
// In frontend
const API_URL = process.env.REACT_APP_API_URL || 'http://localhost:5000';
axios.defaults.baseURL = API_URL;
```

---

## 🛠️ Debugging Tools

### Browser DevTools
```
F12 or Right-click → Inspect
```

**Console Tab:**
- See JavaScript errors
- Log values: `console.log(variable)`

**Network Tab:**
- See API calls
- Check request/response
- Check status codes

**Application Tab:**
- View localStorage
- Clear storage
- Check cookies

### MongoDB Compass
- Visual database browser
- Download: https://www.mongodb.com/products/compass
- Connect with same URI as app
- View/edit documents

### Postman
- Test API endpoints
- Download: https://www.postman.com/
- Import collection
- Test without frontend

### React DevTools
- Chrome extension
- View component tree
- Inspect props/state
- Profile performance

---

## 📝 Logging Tips

### Backend Logging
Add to routes:
```javascript
console.log('Request body:', req.body);
console.log('User:', req.user);
console.log('Query result:', data);
```

### Frontend Logging
Add to components:
```javascript
console.log('State:', complaints);
console.log('User:', user);
console.log('Form data:', formData);
```

### MongoDB Logging
Enable in `server.js`:
```javascript
mongoose.set('debug', true);
```

---

## 🆘 Still Having Issues?

### Check These:
1. ✅ Node.js version (v14+)
2. ✅ MongoDB running
3. ✅ All dependencies installed
4. ✅ .env file configured
5. ✅ Ports available (3000, 5000)
6. ✅ No firewall blocking
7. ✅ Internet connection (for Atlas)

### Get Help:
1. Check browser console
2. Check terminal output
3. Check MongoDB logs
4. Search error message online
5. Check GitHub issues
6. Ask on Stack Overflow

### Useful Commands:
```bash
# Check Node version
node --version

# Check npm version
npm --version

# Check MongoDB version
mongod --version

# List running processes
# Windows:
tasklist

# Mac/Linux:
ps aux

# Check port usage
# Windows:
netstat -ano

# Mac/Linux:
lsof -i
```

---

## 🎯 Prevention Tips

1. **Always check console** for errors
2. **Read error messages** carefully
3. **Test one feature** at a time
4. **Commit working code** frequently
5. **Keep dependencies updated** (carefully)
6. **Use version control** (Git)
7. **Document changes** you make
8. **Test on different browsers**
9. **Backup database** regularly
10. **Keep .env.example** updated

---

Good luck! 🚀
