# 🚀 Quick Start Guide

## ⚡ 5-Minute Setup

### Step 1: Install Everything (2 minutes)

**Windows:**
```bash
setup.bat
```

**Mac/Linux:**
```bash
npm run install-all
```

### Step 2: Configure Backend (1 minute)

Create `backend/.env`:
```env
PORT=5000
MONGODB_URI=mongodb://localhost:27017/complaint_management
JWT_SECRET=my_super_secret_key_12345
NODE_ENV=development
```

### Step 3: Start MongoDB (30 seconds)

**Windows:**
```bash
net start MongoDB
```

**Mac:**
```bash
brew services start mongodb-community
```

**Linux:**
```bash
sudo systemctl start mongod
```

**Don't have MongoDB?** Use MongoDB Atlas (free):
1. Go to https://www.mongodb.com/cloud/atlas
2. Create free cluster
3. Get connection string
4. Update `MONGODB_URI` in `.env`

### Step 4: Run the App (30 seconds)

**Windows:**
```bash
start.bat
```

**Mac/Linux:**
```bash
npm run dev
```

### Step 5: Open Browser (30 seconds)

Go to: http://localhost:3000

## 🎯 First Login

### Register Your First User

1. Click "Register here"
2. Fill in details:
   - Name: Your Name
   - Email: your@email.com
   - Password: password123
   - Role: Choose (Student/Staff/Admin)
   - Department: Your Department
3. Click "Register"
4. You'll be auto-logged in!

### Test the System

**As Student:**
1. Click "+ New Complaint"
2. Fill the form
3. Upload files (optional)
4. Submit
5. See it in your dashboard!

**As Staff:**
1. Admin needs to assign complaints to you first
2. View assigned complaints
3. Click "Update Status"
4. Change status and add feedback
5. Submit

**As Admin:**
1. See all complaints
2. Click "Assign/Edit" on any complaint
3. Select staff member
4. Set priority
5. View analytics charts

## 🎨 What You'll See

### Beautiful UI Features
- ✨ Smooth animations on every interaction
- 🎨 Modern gradient background
- 📱 Fully responsive (try on mobile!)
- 🔔 Toast notifications for all actions
- 📊 Interactive charts (Admin only)
- 🎯 Color-coded status badges

### Dashboard Highlights

**Student Dashboard:**
- 4 stat cards (Total, Pending, In Progress, Resolved)
- List of all your complaints
- Status tracking with colors
- Feedback from staff

**Staff Dashboard:**
- Your assigned complaints
- Quick status update buttons
- Student contact information
- Workload statistics

**Admin Dashboard:**
- System-wide statistics
- Pie chart for status distribution
- Bar chart for categories
- Assign complaints to staff
- Delete complaints
- Average resolution time

## 🔧 Troubleshooting

### "Cannot connect to MongoDB"
```bash
# Check if MongoDB is running
# Windows:
sc query MongoDB

# Mac/Linux:
sudo systemctl status mongod
```

### "Port 3000 already in use"
```bash
# Kill the process
# Windows:
netstat -ano | findstr :3000
taskkill /PID <PID> /F

# Mac/Linux:
lsof -ti:3000 | xargs kill -9
```

### "Port 5000 already in use"
Change in `backend/.env`:
```env
PORT=5001
```

### "Module not found"
```bash
# Reinstall dependencies
cd backend
npm install
cd ../frontend
npm install
```

## 📱 Test on Mobile

1. Find your computer's IP address:
   - Windows: `ipconfig`
   - Mac/Linux: `ifconfig`
2. On your phone, go to: `http://YOUR_IP:3000`
3. Make sure phone and computer are on same WiFi

## 🎓 Sample Data

### Create Test Users

**Admin:**
- Email: admin@college.edu
- Password: admin123
- Role: admin

**Staff:**
- Email: staff@college.edu
- Password: staff123
- Role: staff

**Student:**
- Email: student@college.edu
- Password: student123
- Role: student

### Sample Complaints

**Infrastructure:**
- "Broken AC in Classroom 301"
- "Leaking pipe in hostel bathroom"

**Academic:**
- "Need more library books on AI"
- "Lab equipment not working"

**Hostel:**
- "WiFi not working in Room 205"
- "Hot water issue in Block B"

## 🚀 Next Steps

1. **Customize**: Edit colors in `frontend/src/index.css`
2. **Add Features**: Extend the API in `backend/routes/`
3. **Deploy**: Follow deployment guide in `SETUP.md`
4. **Secure**: Change JWT_SECRET in production
5. **Scale**: Add more staff, categories, or features

## 📚 Learn More

- **Full Setup**: See `SETUP.md`
- **Features**: See `FEATURES.md`
- **API Docs**: See `SETUP.md` API section
- **Code Structure**: Explore the folders

## 💡 Tips

- Use Chrome DevTools to see API calls
- Check browser console for errors
- MongoDB Compass for database visualization
- Postman for API testing
- React DevTools for component inspection

## 🎉 You're Ready!

Your complaint management system is now running with:
- ✅ Beautiful, modern UI
- ✅ Role-based authentication
- ✅ File uploads
- ✅ Real-time updates
- ✅ Analytics dashboard
- ✅ Responsive design
- ✅ Smooth animations

Enjoy building! 🚀
