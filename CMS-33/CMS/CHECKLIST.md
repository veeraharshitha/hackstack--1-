# ✅ Setup Checklist

Use this checklist to ensure everything is set up correctly.

---

## 📋 Pre-Installation Checklist

- [ ] Node.js installed (v14 or higher)
  - Check: `node --version`
- [ ] npm installed
  - Check: `npm --version`
- [ ] MongoDB installed OR MongoDB Atlas account created
  - Local: `mongod --version`
  - Atlas: Account at mongodb.com/cloud/atlas
- [ ] Git installed (optional, for version control)
  - Check: `git --version`
- [ ] Code editor installed (VS Code recommended)

---

## 📦 Installation Checklist

- [ ] Downloaded/cloned the project
- [ ] Opened terminal in project root
- [ ] Ran installation command:
  - [ ] Windows: `setup.bat`
  - [ ] Mac/Linux: `npm run install-all`
- [ ] All dependencies installed without errors
- [ ] No red error messages in terminal

---

## ⚙️ Configuration Checklist

### Backend Configuration
- [ ] Navigated to `backend` folder
- [ ] Created `.env` file (copied from `.env.example`)
- [ ] Set `MONGODB_URI` in `.env`
  - [ ] Local: `mongodb://localhost:27017/complaint_management`
  - [ ] Atlas: Your connection string
- [ ] Set `JWT_SECRET` in `.env` (random string, min 32 characters)
- [ ] Set `PORT=5000` in `.env`
- [ ] Set `NODE_ENV=development` in `.env`
- [ ] Saved `.env` file

### Frontend Configuration
- [ ] No configuration needed (uses proxy)
- [ ] Verified `package.json` has `"proxy": "http://localhost:5000"`

---

## 🗄️ Database Checklist

### Local MongoDB
- [ ] MongoDB service is running
  - Windows: `net start MongoDB`
  - Mac: `brew services start mongodb-community`
  - Linux: `sudo systemctl start mongod`
- [ ] Can connect to MongoDB
  - Test: `mongo` or `mongosh` in terminal
- [ ] Database will be created automatically on first run

### MongoDB Atlas
- [ ] Created free account
- [ ] Created cluster (M0 free tier)
- [ ] Created database user
- [ ] Added IP address to whitelist (0.0.0.0/0 for testing)
- [ ] Copied connection string
- [ ] Updated `.env` with connection string
- [ ] Replaced `<password>` in connection string
- [ ] Replaced `<dbname>` with `complaint_management`

---

## 🚀 Running the Application Checklist

- [ ] MongoDB is running
- [ ] Terminal is open in project root
- [ ] Ran start command:
  - [ ] Windows: `start.bat`
  - [ ] Mac/Linux: `npm run dev`
- [ ] Backend started successfully
  - [ ] See: "✅ MongoDB Connected"
  - [ ] See: "🚀 Server running on port 5000"
- [ ] Frontend started successfully
  - [ ] See: "Compiled successfully!"
  - [ ] Browser opened automatically
- [ ] No error messages in terminal

---

## 🌐 Browser Checklist

- [ ] Browser opened to `http://localhost:3000`
- [ ] Login page is visible
- [ ] Page looks good (gradient background, white card)
- [ ] No errors in browser console (F12)
- [ ] Can see "Welcome Back" heading
- [ ] Email and password fields are visible
- [ ] "Register here" link is visible

---

## 👤 First User Checklist

### Registration
- [ ] Clicked "Register here" link
- [ ] Registration form is visible
- [ ] Filled in all fields:
  - [ ] Name
  - [ ] Email
  - [ ] Password
  - [ ] Role (selected one)
  - [ ] Department
  - [ ] Phone
- [ ] Clicked "Register" button
- [ ] Saw success toast notification
- [ ] Redirected to dashboard

### Login (if already registered)
- [ ] Entered email
- [ ] Entered password
- [ ] Clicked "Login" button
- [ ] Saw success toast notification
- [ ] Redirected to correct dashboard based on role

---

## 🎯 Dashboard Checklist

### Student Dashboard
- [ ] Can see "Student Dashboard" heading
- [ ] Can see 4 statistics cards
- [ ] Can see "+ New Complaint" button
- [ ] Can see "My Complaints" section
- [ ] Navbar shows user name and role
- [ ] Logout button works

### Staff Dashboard
- [ ] Can see "Staff Dashboard" heading
- [ ] Can see 4 statistics cards
- [ ] Can see "Assigned Complaints" section
- [ ] Can update complaint status
- [ ] Navbar shows user name and role
- [ ] Logout button works

### Admin Dashboard
- [ ] Can see "Admin Dashboard" heading
- [ ] Can see 4 statistics cards
- [ ] Can see analytics charts
- [ ] Can see "All Complaints" section
- [ ] Can assign complaints to staff
- [ ] Can delete complaints
- [ ] Navbar shows user name and role
- [ ] Logout button works

---

## ✨ Feature Testing Checklist

### Student Features
- [ ] Can click "+ New Complaint"
- [ ] Modal opens with form
- [ ] Can fill in title
- [ ] Can fill in description
- [ ] Can select category
- [ ] Can select priority
- [ ] Can upload files (optional)
- [ ] Can submit complaint
- [ ] Sees success toast
- [ ] Complaint appears in list
- [ ] Statistics update

### Staff Features (need admin to assign first)
- [ ] Can see assigned complaints
- [ ] Can click "Update Status"
- [ ] Modal opens with form
- [ ] Can change status
- [ ] Can add feedback
- [ ] Can submit update
- [ ] Sees success toast
- [ ] Complaint updates in list

### Admin Features
- [ ] Can see all complaints
- [ ] Can click "Assign/Edit"
- [ ] Modal opens with form
- [ ] Can select staff member
- [ ] Can change priority
- [ ] Can submit assignment
- [ ] Sees success toast
- [ ] Can delete complaints
- [ ] Charts display correctly
- [ ] Statistics are accurate

---

## 🎨 UI/UX Checklist

- [ ] Gradient background is visible
- [ ] Cards have shadows
- [ ] Hover effects work on cards
- [ ] Buttons change on hover
- [ ] Modal animations are smooth
- [ ] Toast notifications appear
- [ ] Status badges are color-coded
- [ ] Priority badges are color-coded
- [ ] Navbar is sticky at top
- [ ] All text is readable
- [ ] No layout issues

---

## 📱 Responsive Design Checklist

### Desktop (> 1024px)
- [ ] 4 columns for statistics
- [ ] Charts side by side
- [ ] Complaints in grid
- [ ] All features accessible

### Tablet (768px - 1024px)
- [ ] 2 columns for statistics
- [ ] Charts side by side
- [ ] Complaints in single column
- [ ] All features accessible

### Mobile (< 768px)
- [ ] 1 column for statistics
- [ ] Charts stacked
- [ ] Complaints in single column
- [ ] Buttons full width
- [ ] All features accessible
- [ ] Touch-friendly

Test by resizing browser or using DevTools (F12) device mode.

---

## 🔐 Security Checklist

- [ ] Passwords are not visible when typing
- [ ] Cannot access dashboards without login
- [ ] Student cannot access staff/admin dashboards
- [ ] Staff cannot access admin dashboard
- [ ] Logout clears session
- [ ] Token is stored in localStorage
- [ ] API calls include authorization header

---

## 🐛 Troubleshooting Checklist

If something doesn't work:

- [ ] Checked browser console (F12) for errors
- [ ] Checked terminal for error messages
- [ ] Verified MongoDB is running
- [ ] Verified `.env` file exists and is configured
- [ ] Verified ports 3000 and 5000 are not in use
- [ ] Tried refreshing the browser
- [ ] Tried restarting the servers
- [ ] Checked TROUBLESHOOTING.md
- [ ] Verified all dependencies are installed

---

## 📚 Documentation Checklist

- [ ] Read WELCOME.txt
- [ ] Read README.md
- [ ] Read QUICK_START.md
- [ ] Bookmarked TROUBLESHOOTING.md
- [ ] Know where to find FEATURES.md
- [ ] Know where to find SETUP.md
- [ ] Know where to find INDEX.md

---

## 🎓 Learning Checklist

- [ ] Understand the project structure
- [ ] Know where backend code is
- [ ] Know where frontend code is
- [ ] Understand role-based access
- [ ] Know how authentication works
- [ ] Understand the API endpoints
- [ ] Know how to add new features

---

## 🚀 Deployment Checklist (Optional)

When ready to deploy:

- [ ] Read DEPLOYMENT.md
- [ ] Created MongoDB Atlas cluster
- [ ] Deployed backend to Railway/Heroku
- [ ] Deployed frontend to Vercel/Netlify
- [ ] Updated environment variables
- [ ] Configured CORS for production
- [ ] Tested all features in production
- [ ] Created admin user in production
- [ ] Verified security settings

---

## ✅ Final Verification

- [ ] Application runs without errors
- [ ] Can register new users
- [ ] Can login successfully
- [ ] All three dashboards work
- [ ] Can create complaints
- [ ] Can update complaints
- [ ] Can assign complaints
- [ ] Charts display correctly
- [ ] File uploads work
- [ ] Responsive design works
- [ ] All animations are smooth
- [ ] Toast notifications work
- [ ] Logout works correctly

---

## 🎉 Success Criteria

You're ready when:

✅ All checkboxes above are checked
✅ Application runs smoothly
✅ No errors in console or terminal
✅ All features work as expected
✅ UI looks beautiful
✅ You understand the codebase

---

## 📝 Notes

Use this space to track issues or customizations:

```
Date: ___________
Issues found:


Solutions applied:


Customizations made:


Next steps:


```

---

## 💡 Pro Tips

1. **Print this checklist** and check items as you go
2. **Don't skip steps** - each one is important
3. **Test thoroughly** before moving to next section
4. **Keep terminal open** to see error messages
5. **Use browser DevTools** to debug issues
6. **Read error messages** carefully
7. **Check TROUBLESHOOTING.md** if stuck
8. **Take breaks** - don't rush

---

## 🆘 Still Having Issues?

If you've checked everything and still have problems:

1. ✅ Verified all checkboxes above
2. ✅ Read TROUBLESHOOTING.md
3. ✅ Checked browser console
4. ✅ Checked terminal output
5. ✅ Restarted everything
6. ✅ Reinstalled dependencies

Then:
- Review SETUP.md for detailed instructions
- Check PROJECT_STRUCTURE.md to understand code
- Search error messages online
- Ask for help with specific error messages

---

**Good luck! You've got this! 🚀**

---

*Last Updated: November 2024*
*Version: 1.0.0*
