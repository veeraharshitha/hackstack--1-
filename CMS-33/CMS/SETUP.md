# Setup Guide - Complaint Management System

## Prerequisites

- Node.js (v14 or higher)
- MongoDB (local or Atlas)
- npm or yarn

## Quick Start

### 1. Install Dependencies

```bash
# Install root dependencies
npm install

# Install backend dependencies
cd backend
npm install

# Install frontend dependencies
cd ../frontend
npm install
cd ..
```

### 2. Configure Backend

Create a `.env` file in the `backend` folder:

```env
PORT=5000
MONGODB_URI=mongodb://localhost:27017/complaint_management
JWT_SECRET=your_super_secret_jwt_key_change_this
NODE_ENV=development
```

**For MongoDB Atlas:**
```env
MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/complaint_management
```

### 3. Start MongoDB (if using local)

```bash
# Windows
net start MongoDB

# macOS/Linux
sudo systemctl start mongod
```

### 4. Run the Application

**Option 1: Run both servers concurrently (Recommended)**
```bash
npm run dev
```

**Option 2: Run separately**

Terminal 1 (Backend):
```bash
cd backend
npm start
```

Terminal 2 (Frontend):
```bash
cd frontend
npm start
```

### 5. Access the Application

- Frontend: http://localhost:3000
- Backend API: http://localhost:5000

## Default Test Accounts

You'll need to register users first, or you can create them via MongoDB:

### Create Admin User (MongoDB Shell)

```javascript
use complaint_management

db.users.insertOne({
  name: "Admin User",
  email: "admin@college.edu",
  password: "$2a$10$YourHashedPasswordHere",
  role: "admin",
  department: "Administration",
  isActive: true,
  createdAt: new Date(),
  updatedAt: new Date()
})
```

**Note:** For password hashing, use the register endpoint or bcrypt.

## Features Overview

### Student Features
- Submit complaints with attachments
- Track complaint status
- View feedback from staff
- Dashboard with statistics

### Staff Features
- View assigned complaints
- Update complaint status
- Provide feedback to students
- Track resolution progress

### Admin Features
- View all complaints
- Assign complaints to staff
- Manage users
- View analytics and charts
- Delete complaints
- Track system-wide metrics

## API Endpoints

### Authentication
- POST `/api/auth/register` - Register new user
- POST `/api/auth/login` - Login user
- GET `/api/auth/me` - Get current user

### Complaints
- GET `/api/complaints` - Get complaints (role-based)
- POST `/api/complaints` - Create complaint (Student)
- GET `/api/complaints/:id` - Get single complaint
- PUT `/api/complaints/:id` - Update complaint (Staff/Admin)
- DELETE `/api/complaints/:id` - Delete complaint (Admin)

### Users
- GET `/api/users` - Get all users (Admin)
- GET `/api/users/staff` - Get staff members (Admin)
- PUT `/api/users/:id` - Update user (Admin)
- DELETE `/api/users/:id` - Delete user (Admin)

### Analytics
- GET `/api/analytics/dashboard` - Get dashboard analytics (Admin)
- GET `/api/analytics/staff-performance` - Get staff performance (Admin)

## Troubleshooting

### MongoDB Connection Error
- Ensure MongoDB is running
- Check connection string in `.env`
- Verify network access (for Atlas)

### Port Already in Use
```bash
# Change PORT in backend/.env
PORT=5001
```

### CORS Issues
- Backend already configured for CORS
- Frontend proxy set to `http://localhost:5000`

### File Upload Issues
- Check `backend/uploads` folder exists
- Verify file size limits (5MB default)
- Allowed formats: jpg, png, pdf, doc, docx

## Production Deployment

### Backend (Heroku/Railway/Render)
1. Set environment variables
2. Ensure MongoDB Atlas connection
3. Build command: `npm install`
4. Start command: `npm start`

### Frontend (Vercel/Netlify)
1. Build command: `npm run build`
2. Publish directory: `build`
3. Set API URL environment variable

## Tech Stack

- **Frontend:** React 18, React Router 6, Framer Motion, Recharts, Axios
- **Backend:** Node.js, Express, MongoDB, Mongoose, JWT
- **Styling:** Custom CSS with modern animations
- **File Upload:** Multer
- **Authentication:** JWT + bcrypt

## Support

For issues or questions, please check:
- MongoDB connection
- Node.js version compatibility
- Port availability
- Environment variables configuration
