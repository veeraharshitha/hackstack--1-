# 🎓 Complaint Management System

A modern, full-stack MERN application for managing complaints in educational institutions with role-based dashboards, real-time updates, and cloud storage.

![MERN Stack](https://img.shields.io/badge/Stack-MERN-green)
![MongoDB Atlas](https://img.shields.io/badge/Database-MongoDB%20Atlas-brightgreen)
![Cloudinary](https://img.shields.io/badge/Storage-Cloudinary-blue)
![Deployed](https://img.shields.io/badge/Deployed-Render%20%2B%20Vercel-success)

---

## ✨ Features

### 🎨 Modern UI/UX
- Beautiful gradient backgrounds with smooth animations
- Framer Motion powered transitions
- Fully responsive design (mobile, tablet, desktop)
- Image preview modal (no new tabs!)
- Toast notifications for all actions

### 🔐 Secure Authentication
- JWT token-based authentication
- bcrypt password hashing
- Role-based access control (Student, Staff, Admin)
- Protected routes on frontend and backend

### 📸 Cloud Storage
- **Cloudinary Integration** - All images stored in cloud
- Automatic image optimization
- Direct URL access
- No local storage needed

### 👥 Three User Roles

**👨‍🎓 Student Dashboard**
- Submit complaints with image attachments
- Track complaint status in real-time
- View feedback from staff
- Personal statistics overview

**👨‍💼 Staff Dashboard**
- View assigned complaints
- Update complaint status
- Provide feedback to students
- Track workload statistics

**👨‍💻 Admin Dashboard**
- View all complaints system-wide
- Assign complaints to staff members
- Interactive analytics charts (Pie & Bar charts)
- Manage users and priorities
- Delete complaints

---

## 🚀 Live Demo

**Frontend:** [Your Vercel URL]
**Backend API:** [Your Render URL]

### Demo Accounts
- **Admin:** admin@college.edu / admin123
- **Staff:** staff@college.edu / staff123
- **Student:** student@college.edu / student123

---

## 🛠️ Tech Stack

### Frontend
- **React 18** - UI library
- **React Router 6** - Navigation
- **Framer Motion** - Animations
- **Recharts** - Charts & graphs
- **Axios** - HTTP client
- **React Toastify** - Notifications
- **Context API** - State management

### Backend
- **Node.js** - Runtime
- **Express.js** - Web framework
- **MongoDB Atlas** - Cloud database
- **Mongoose** - ODM
- **JWT** - Authentication
- **bcrypt** - Password hashing
- **Multer** - File uploads
- **Cloudinary** - Cloud storage

### Deployment
- **Frontend:** Vercel (Free)
- **Backend:** Render (Free)
- **Database:** MongoDB Atlas (Free)
- **Storage:** Cloudinary (Free)

---

## 📁 Project Structure

```
CMS/
├── backend/                    # Express.js Backend
│   ├── middleware/            # Auth & upload middleware
│   ├── models/                # MongoDB schemas
│   ├── routes/                # API endpoints
│   └── server.js              # Entry point
│
├── frontend/                  # React Frontend
│   ├── public/               # Static files
│   └── src/
│       ├── components/       # Reusable components
│       ├── context/          # State management
│       ├── pages/            # Page components
│       ├── config/           # Axios configuration
│       └── App.js            # Main app
│
└── Documentation/            # Deployment guides
```

---

## 🚀 Quick Start (Local Development)

### Prerequisites
- Node.js (v14+)
- npm or yarn
- Git

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/YOUR_USERNAME/complaint-management-system.git
cd complaint-management-system/CMS
```

2. **Install dependencies**
```bash
# Install root dependencies
npm install

# Install backend dependencies
cd backend
npm install

# Install frontend dependencies
cd ../frontend
npm install
```

3. **Environment Variables**

Backend `.env` (already configured):
```env
PORT=5000
MONGODB_URI=mongodb+srv://satyaa:satyaa14@cluster0.kwdu6qx.mongodb.net/complaint_management
JWT_SECRET=complaint_management_secret_key_2024_change_in_production
NODE_ENV=development
CLOUDINARY_CLOUD_NAME=dv8vaseur
CLOUDINARY_API_KEY=717732584243594
CLOUDINARY_API_SECRET=94w0MbskCQzyv_DHDODl5X6M8aM
```

Frontend `.env`:
```env
REACT_APP_API_URL=http://localhost:5000
```

4. **Run the application**
```bash
# From CMS root directory
npm run dev
```

5. **Open browser**
- Frontend: http://localhost:3000
- Backend: http://localhost:5000

---

## 🌐 Deployment

### Complete Step-by-Step Guide

📖 **[GITHUB_TO_DEPLOYMENT.md](GITHUB_TO_DEPLOYMENT.md)** - Full deployment guide

⚡ **[QUICK_DEPLOY.md](QUICK_DEPLOY.md)** - Quick reference

### Quick Deploy Steps

1. **Push to GitHub**
```bash
git init
git add .
git commit -m "Initial commit"
git remote add origin YOUR_REPO_URL
git push -u origin main
```

2. **Deploy Backend (Render)**
   - Connect GitHub repo
   - Root Directory: `backend`
   - Add environment variables
   - Deploy

3. **Deploy Frontend (Vercel)**
   - Connect GitHub repo
   - Root Directory: `frontend`
   - Add `REACT_APP_API_URL`
   - Deploy

4. **Update CORS**
   - Add Vercel URL to backend CORS
   - Push changes

✅ Done! Your app is live!

---

## 📊 API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `GET /api/auth/me` - Get current user

### Complaints
- `GET /api/complaints` - Get complaints (role-filtered)
- `POST /api/complaints` - Create complaint (Student)
- `GET /api/complaints/:id` - Get single complaint
- `PUT /api/complaints/:id` - Update complaint (Staff/Admin)
- `DELETE /api/complaints/:id` - Delete complaint (Admin)

### Users (Admin only)
- `GET /api/users` - Get all users
- `GET /api/users/staff` - Get staff members

### Analytics (Admin only)
- `GET /api/analytics/dashboard` - Dashboard stats

---

## 🎨 Screenshots

### Landing Page
Beautiful gradient background with feature highlights

### Student Dashboard
- Submit complaints with image upload
- Track status in real-time
- View feedback

### Staff Dashboard
- View assigned complaints
- Update status and provide feedback
- See student details

### Admin Dashboard
- System-wide statistics
- Interactive charts
- Assign and manage complaints

### Image Preview
- Click images to preview in modal
- No new tabs needed
- Smooth animations

---

## 🔒 Security Features

- ✅ JWT token authentication
- ✅ Password hashing with bcrypt (10 rounds)
- ✅ Role-based authorization
- ✅ Protected API routes
- ✅ Protected frontend routes
- ✅ CORS configuration
- ✅ File type validation
- ✅ File size limits (5MB)

---

## 📈 Database Schema

### Users Collection
```javascript
{
  name: String,
  email: String (unique),
  password: String (hashed),
  role: String (student/staff/admin),
  department: String,
  phone: String,
  isActive: Boolean,
  timestamps: true
}
```

### Complaints Collection
```javascript
{
  title: String,
  description: String,
  category: String (enum),
  priority: String (enum),
  status: String (enum),
  student: ObjectId (ref: User),
  assignedTo: ObjectId (ref: User),
  attachments: [{
    filename: String,
    path: String (Cloudinary URL),
    cloudinaryId: String
  }],
  feedback: String,
  resolvedAt: Date,
  timestamps: true
}
```

---

## 🎯 Key Features Implemented

1. ✅ **Cloud Storage** - Cloudinary integration for images
2. ✅ **Image Preview** - Modal preview without new tabs
3. ✅ **MongoDB Atlas** - Cloud database
4. ✅ **Role-Based Access** - Three user types
5. ✅ **Real-time Updates** - Instant UI updates
6. ✅ **Responsive Design** - Works on all devices
7. ✅ **Analytics Dashboard** - Charts and statistics
8. ✅ **File Upload** - Multiple file support
9. ✅ **Toast Notifications** - User feedback
10. ✅ **Smooth Animations** - Framer Motion

---

## 🐛 Troubleshooting

See **[GITHUB_TO_DEPLOYMENT.md](GITHUB_TO_DEPLOYMENT.md)** for detailed troubleshooting.

**Common Issues:**
- CORS Error → Update backend CORS with frontend URL
- MongoDB Connection → Check IP whitelist (0.0.0.0/0)
- Image Upload Failed → Verify Cloudinary credentials
- API Not Found → Check `REACT_APP_API_URL`

---

## 💰 Cost

**Total: $0/month** (Free tier for all services)

- Render: Free (750 hours/month)
- Vercel: Free (100 GB bandwidth)
- MongoDB Atlas: Free (512 MB)
- Cloudinary: Free (25 GB storage)

---

## 📝 License

This project is open source and available under the MIT License.

---

## 🤝 Contributing

Contributions are welcome! Please:
1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

---

## 👨‍💻 Author

**Your Name**
- GitHub: [@yourusername](https://github.com/yourusername)
- LinkedIn: [Your LinkedIn](https://linkedin.com/in/yourprofile)

---

## 🙏 Acknowledgments

- React team for amazing framework
- MongoDB team for excellent database
- Cloudinary for cloud storage
- Render & Vercel for free hosting
- All open-source contributors

---

## 📞 Support

Need help?
1. Check [GITHUB_TO_DEPLOYMENT.md](GITHUB_TO_DEPLOYMENT.md)
2. Check [QUICK_DEPLOY.md](QUICK_DEPLOY.md)
3. Open an issue on GitHub
4. Check browser console for errors

---

<div align="center">

**Built with ❤️ using the MERN Stack**

⭐ Star this repo if you find it helpful!

[Live Demo](#) • [Documentation](GITHUB_TO_DEPLOYMENT.md) • [Quick Deploy](QUICK_DEPLOY.md)

</div>
