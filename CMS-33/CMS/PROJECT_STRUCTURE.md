# 📁 Project Structure

```
complaint-management-system/
│
├── 📂 backend/                          # Express.js Backend
│   ├── 📂 middleware/                   # Custom middleware
│   │   ├── auth.js                      # JWT authentication & authorization
│   │   └── upload.js                    # Multer file upload configuration
│   │
│   ├── 📂 models/                       # MongoDB Mongoose models
│   │   ├── User.js                      # User schema (Student/Staff/Admin)
│   │   └── Complaint.js                 # Complaint schema
│   │
│   ├── 📂 routes/                       # API route handlers
│   │   ├── auth.js                      # Authentication routes (login/register)
│   │   ├── complaints.js                # Complaint CRUD operations
│   │   ├── users.js                     # User management (Admin)
│   │   └── analytics.js                 # Dashboard analytics & stats
│   │
│   ├── 📂 uploads/                      # File upload storage
│   │   └── .gitkeep                     # Keep folder in git
│   │
│   ├── server.js                        # Express server entry point
│   ├── package.json                     # Backend dependencies
│   ├── .env.example                     # Environment variables template
│   └── .gitignore                       # Git ignore rules
│
├── 📂 frontend/                         # React Frontend
│   ├── 📂 public/                       # Static files
│   │   └── index.html                   # HTML template
│   │
│   ├── 📂 src/                          # React source code
│   │   ├── 📂 components/               # Reusable components
│   │   │   ├── Navbar.js                # Navigation bar
│   │   │   ├── Navbar.css               # Navbar styles
│   │   │   ├── Modal.js                 # Modal component
│   │   │   ├── Modal.css                # Modal styles
│   │   │   └── PrivateRoute.js          # Protected route wrapper
│   │   │
│   │   ├── 📂 context/                  # React Context API
│   │   │   ├── AuthContext.js           # Authentication state & methods
│   │   │   └── ComplaintContext.js      # Complaint state & methods
│   │   │
│   │   ├── 📂 pages/                    # Page components
│   │   │   ├── Login.js                 # Login page
│   │   │   ├── Login.css                # Auth pages styles
│   │   │   ├── Register.js              # Registration page
│   │   │   ├── StudentDashboard.js      # Student dashboard
│   │   │   ├── StudentDashboard.css     # Dashboard styles
│   │   │   ├── StaffDashboard.js        # Staff dashboard
│   │   │   ├── AdminDashboard.js        # Admin dashboard
│   │   │   └── AdminDashboard.css       # Admin specific styles
│   │   │
│   │   ├── App.js                       # Main app component & routing
│   │   ├── App.css                      # App-level styles
│   │   ├── index.js                     # React entry point
│   │   └── index.css                    # Global styles & variables
│   │
│   ├── package.json                     # Frontend dependencies
│   └── .gitignore                       # Git ignore rules
│
├── 📄 package.json                      # Root package (scripts)
├── 📄 .gitignore                        # Global git ignore
├── 📄 README.md                         # Project overview
├── 📄 SETUP.md                          # Detailed setup instructions
├── 📄 QUICK_START.md                    # 5-minute quick start
├── 📄 FEATURES.md                       # Complete features list
├── 📄 PROJECT_STRUCTURE.md              # This file
├── 📄 setup.bat                         # Windows setup script
└── 📄 start.bat                         # Windows start script
```

## 🎯 Key Files Explained

### Backend

#### `server.js`
- Express app initialization
- Middleware setup (CORS, JSON parsing)
- Route mounting
- MongoDB connection
- Error handling

#### `middleware/auth.js`
- `protect`: Verify JWT token
- `authorize`: Check user role
- Used to secure routes

#### `middleware/upload.js`
- Multer configuration
- File type validation
- Size limits (5MB)
- Storage location

#### `models/User.js`
- User schema definition
- Password hashing (pre-save hook)
- Password comparison method
- Roles: student, staff, admin

#### `models/Complaint.js`
- Complaint schema
- Status tracking
- File attachments array
- References to User model

#### `routes/auth.js`
- POST `/api/auth/register` - Create account
- POST `/api/auth/login` - Login
- GET `/api/auth/me` - Get current user

#### `routes/complaints.js`
- GET `/api/complaints` - List (role-filtered)
- POST `/api/complaints` - Create (Student)
- GET `/api/complaints/:id` - Get one
- PUT `/api/complaints/:id` - Update (Staff/Admin)
- DELETE `/api/complaints/:id` - Delete (Admin)

#### `routes/users.js`
- GET `/api/users` - All users (Admin)
- GET `/api/users/staff` - Staff list (Admin)
- PUT `/api/users/:id` - Update user (Admin)
- DELETE `/api/users/:id` - Delete user (Admin)

#### `routes/analytics.js`
- GET `/api/analytics/dashboard` - Stats & charts
- GET `/api/analytics/staff-performance` - Staff metrics

### Frontend

#### `App.js`
- React Router setup
- Route definitions
- Context providers
- Toast container

#### `context/AuthContext.js`
- User state management
- Login/logout functions
- Token handling
- LocalStorage persistence

#### `context/ComplaintContext.js`
- Complaints state
- CRUD operations
- API calls with axios
- Toast notifications

#### `components/Navbar.js`
- User info display
- Logout button
- Sticky navigation
- Animated entrance

#### `components/Modal.js`
- Reusable modal
- Framer Motion animations
- Backdrop blur
- Close on overlay click

#### `components/PrivateRoute.js`
- Route protection
- Role-based access
- Loading state
- Auto-redirect

#### `pages/Login.js` & `Register.js`
- Authentication forms
- Form validation
- Error handling
- Auto-redirect on success

#### `pages/StudentDashboard.js`
- Statistics cards
- Complaint list
- Create complaint modal
- File upload

#### `pages/StaffDashboard.js`
- Assigned complaints
- Update status modal
- Feedback form
- Student info display

#### `pages/AdminDashboard.js`
- System statistics
- Analytics charts (Recharts)
- Assign complaints
- Delete functionality
- Staff management

## 🎨 Styling Architecture

### Global Styles (`index.css`)
- CSS variables (colors, spacing)
- Reset styles
- Utility classes
- Form controls
- Buttons
- Badges
- Responsive breakpoints

### Component Styles
- Scoped to component
- BEM-like naming
- Mobile-first approach
- Hover/active states

### Color System
```css
--primary: #6366f1      /* Indigo */
--secondary: #ec4899    /* Pink */
--success: #10b981      /* Green */
--warning: #f59e0b      /* Amber */
--danger: #ef4444       /* Red */
--dark: #1e293b         /* Slate */
--light: #f8fafc        /* Gray */
```

## 🔄 Data Flow

### Authentication Flow
```
User → Login Form → AuthContext.login()
  → API Call → JWT Token → LocalStorage
  → Set User State → Redirect to Dashboard
```

### Complaint Creation Flow
```
Student → New Complaint Form → ComplaintContext.createComplaint()
  → FormData with Files → API Call → MongoDB
  → Update State → Toast Success → Close Modal
```

### Status Update Flow
```
Staff → Update Button → Modal → Form Submit
  → ComplaintContext.updateComplaint() → API Call
  → MongoDB Update → Refresh State → Toast Success
```

## 🔐 Security Layers

1. **JWT Authentication**: Token-based auth
2. **Password Hashing**: bcrypt with salt
3. **Role-Based Access**: Middleware checks
4. **Protected Routes**: Frontend & backend
5. **Input Validation**: Express validator ready
6. **File Type Validation**: Multer filters
7. **CORS Configuration**: Controlled origins

## 📦 Dependencies

### Backend
- `express` - Web framework
- `mongoose` - MongoDB ODM
- `bcryptjs` - Password hashing
- `jsonwebtoken` - JWT tokens
- `cors` - Cross-origin requests
- `dotenv` - Environment variables
- `multer` - File uploads
- `express-validator` - Input validation

### Frontend
- `react` - UI library
- `react-router-dom` - Routing
- `axios` - HTTP client
- `framer-motion` - Animations
- `react-toastify` - Notifications
- `recharts` - Charts & graphs

## 🚀 Build & Deploy

### Development
```bash
npm run dev          # Both servers
npm run server       # Backend only
npm run client       # Frontend only
```

### Production
```bash
cd frontend
npm run build        # Creates optimized build

cd backend
npm start            # Production server
```

## 📊 Database Schema

### Users Collection
```javascript
{
  _id: ObjectId,
  name: String,
  email: String (unique),
  password: String (hashed),
  role: String (enum),
  department: String,
  phone: String,
  isActive: Boolean,
  createdAt: Date,
  updatedAt: Date
}
```

### Complaints Collection
```javascript
{
  _id: ObjectId,
  title: String,
  description: String,
  category: String (enum),
  priority: String (enum),
  status: String (enum),
  student: ObjectId (ref: User),
  assignedTo: ObjectId (ref: User),
  attachments: [{
    filename: String,
    path: String,
    uploadedAt: Date
  }],
  feedback: String,
  resolvedAt: Date,
  createdAt: Date,
  updatedAt: Date
}
```

## 🎯 Future Enhancements

- [ ] Email notifications
- [ ] Real-time chat
- [ ] Advanced search & filters
- [ ] Export to PDF/Excel
- [ ] Mobile app (React Native)
- [ ] Push notifications
- [ ] Comment system
- [ ] File preview
- [ ] Bulk operations
- [ ] Advanced analytics
