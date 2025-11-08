# 🔑 Registration Keys Guide

## Overview

To prevent unauthorized access, Admin and Staff roles require a **registration key** during signup. Students can register freely without a key.

---

## 🔐 Registration Keys

### Current Keys (Change these in production!)

**Admin Registration Key:**
```
ADMIN2024SECRET
```

**Staff Registration Key:**
```
STAFF2024SECRET
```

**Student:**
- No key required ✅

---

## 📝 How It Works

### For Students
1. Go to Register page
2. Select "Student" role
3. Fill in details
4. Click Register
5. ✅ Account created!

### For Staff
1. Go to Register page
2. Select "Staff" role
3. **Registration Key field appears** 🔑
4. Enter: `STAFF2024SECRET`
5. Fill in other details
6. Click Register
7. ✅ Account created!

### For Admin
1. Go to Register page
2. Select "Admin" role
3. **Registration Key field appears** 🔑
4. Enter: `ADMIN2024SECRET`
5. Fill in other details
6. Click Register
7. ✅ Account created!

---

## 🔒 Security Features

### What Happens Without Key?

**If wrong key entered:**
- ❌ Registration fails
- Error: "Invalid admin/staff registration key"
- Message: "Contact administrator for the correct key"

**If no key entered:**
- ❌ Registration fails
- Form validation prevents submission

### Key Validation
- Keys are stored in backend `.env` file
- Keys are validated server-side (secure)
- Keys are never exposed to frontend
- Keys are case-sensitive

---

## 🛠️ Changing Registration Keys

### For Development

Edit `CMS/backend/.env`:

```env
# Registration Keys (Keep these secret!)
ADMIN_REGISTRATION_KEY=YOUR_NEW_ADMIN_KEY
STAFF_REGISTRATION_KEY=YOUR_NEW_STAFF_KEY
```

### For Production (Render)

1. Go to Render Dashboard
2. Select your backend service
3. Go to **Environment** tab
4. Update these variables:
   - `ADMIN_REGISTRATION_KEY` = Your new admin key
   - `STAFF_REGISTRATION_KEY` = Your new staff key
5. Click **Save Changes**
6. Service will auto-redeploy

### Recommended Key Format

Use strong, random keys:

```bash
# Generate random keys (Linux/Mac)
openssl rand -base64 32

# Or use online generator
# https://randomkeygen.com/
```

**Example strong keys:**
```
ADMIN_REGISTRATION_KEY=Xk9mP2vL8qR4nT6wY3zA5bC7dE1fG0hJ
STAFF_REGISTRATION_KEY=Qa2Ws3Ed4Rf5Tg6Yh7Uj8Ik9Ol0Pm1Zx
```

---

## 📋 Sharing Keys

### How to Share Keys Securely

**❌ Don't:**
- Post in public forums
- Send via email
- Share on social media
- Commit to GitHub
- Share in screenshots

**✅ Do:**
- Share in person
- Use encrypted messaging (Signal, WhatsApp)
- Use password managers (1Password, LastPass)
- Share via secure company channels
- Change keys periodically

### Who Should Have Keys?

**Admin Key:**
- System administrators only
- IT department heads
- Very limited distribution

**Staff Key:**
- HR department
- Department heads
- Authorized staff members

**Student Key:**
- Not needed (open registration)

---

## 🎯 Use Cases

### Scenario 1: New Admin Needed
1. Current admin shares `ADMIN_REGISTRATION_KEY` securely
2. New admin goes to register page
3. Selects "Admin" role
4. Enters registration key
5. Completes registration
6. Can now login as admin

### Scenario 2: New Staff Member
1. HR shares `STAFF_REGISTRATION_KEY` with new staff
2. Staff member registers with key
3. Account created with staff privileges
4. Can login and access staff dashboard

### Scenario 3: Student Registration
1. Student goes to register page
2. Selects "Student" role (default)
3. No key required
4. Registers freely
5. Can login and submit complaints

---

## 🔄 Key Rotation

### When to Change Keys

Change keys when:
- Keys are compromised
- Staff member leaves
- Every 6 months (security best practice)
- After unauthorized access attempt
- When moving to production

### How to Rotate Keys

1. **Generate new keys**
   ```bash
   openssl rand -base64 32
   ```

2. **Update backend .env**
   ```env
   ADMIN_REGISTRATION_KEY=NEW_KEY_HERE
   STAFF_REGISTRATION_KEY=NEW_KEY_HERE
   ```

3. **Update production (Render)**
   - Update environment variables
   - Save changes

4. **Notify authorized users**
   - Send new keys securely
   - Update documentation

5. **Test registration**
   - Try registering with new keys
   - Verify old keys don't work

---

## 🐛 Troubleshooting

### "Invalid registration key" Error

**Possible causes:**
1. Wrong key entered
2. Typo in key
3. Extra spaces in key
4. Wrong role selected
5. Keys not set in backend

**Solutions:**
1. Double-check the key
2. Copy-paste instead of typing
3. Verify role selection
4. Check backend `.env` file
5. Check Render environment variables

### Registration Key Field Not Showing

**Cause:** Role is set to "Student"

**Solution:** Select "Staff" or "Admin" role

### Key Works Locally But Not in Production

**Cause:** Environment variables not set in Render

**Solution:**
1. Go to Render Dashboard
2. Environment tab
3. Add both registration key variables
4. Save and redeploy

---

## 📊 Current Configuration

### Backend Environment Variables

```env
# In CMS/backend/.env
ADMIN_REGISTRATION_KEY=ADMIN2024SECRET
STAFF_REGISTRATION_KEY=STAFF2024SECRET
```

### Frontend Behavior

- **Student role:** No key field shown
- **Staff role:** Key field appears (password type)
- **Admin role:** Key field appears (password type)
- Field is required when visible
- Animated appearance (smooth transition)

### Backend Validation

```javascript
// Admin registration
if (role === 'admin') {
  if (registrationKey !== process.env.ADMIN_REGISTRATION_KEY) {
    return 403 error
  }
}

// Staff registration
if (role === 'staff') {
  if (registrationKey !== process.env.STAFF_REGISTRATION_KEY) {
    return 403 error
  }
}

// Student registration
// No key validation needed
```

---

## 🎓 For Deployment

### Add to Render Environment Variables

When deploying to Render, add these:

| Key | Value |
|-----|-------|
| `ADMIN_REGISTRATION_KEY` | `ADMIN2024SECRET` (or your custom key) |
| `STAFF_REGISTRATION_KEY` | `STAFF2024SECRET` (or your custom key) |

### Update Documentation

After deployment, update:
1. README.md - Mention registration keys
2. Share keys with authorized users
3. Document key distribution process
4. Set up key rotation schedule

---

## 📝 Best Practices

### Security
- ✅ Use strong, random keys
- ✅ Change default keys in production
- ✅ Rotate keys periodically
- ✅ Limit key distribution
- ✅ Use secure channels to share
- ✅ Log registration attempts
- ✅ Monitor for unauthorized access

### Management
- ✅ Document who has keys
- ✅ Track key usage
- ✅ Revoke keys when needed
- ✅ Have backup admin accounts
- ✅ Test keys after changes
- ✅ Keep keys in password manager

### User Experience
- ✅ Clear error messages
- ✅ Helpful instructions
- ✅ Contact info for key requests
- ✅ Smooth UI transitions
- ✅ Password field for keys (hidden)

---

## 🎉 Benefits

### Security
- Prevents unauthorized admin/staff accounts
- Controls who can access privileged features
- Reduces spam registrations
- Protects system integrity

### Management
- Easy to distribute access
- Can revoke access by changing keys
- Audit trail of registrations
- Flexible access control

### User Experience
- Students register freely
- Staff/Admin get secure access
- Clear process for all roles
- Professional security approach

---

## 📞 Support

### For Users

**Need a registration key?**
- Contact your system administrator
- Email: admin@college.edu
- Provide: Name, Role, Department

**Key not working?**
- Verify you copied it correctly
- Check for extra spaces
- Ensure correct role selected
- Contact administrator

### For Administrators

**Managing keys:**
- Store keys securely
- Use password manager
- Document distribution
- Set rotation schedule

**Issues:**
- Check backend logs
- Verify environment variables
- Test with known good keys
- Check Render configuration

---

## ✅ Quick Reference

**Default Keys:**
- Admin: `ADMIN2024SECRET`
- Staff: `STAFF2024SECRET`
- Student: No key needed

**Where to Set:**
- Development: `CMS/backend/.env`
- Production: Render Environment Variables

**How to Change:**
1. Update `.env` or Render
2. Notify users
3. Test registration
4. Update documentation

---

<div align="center">

**🔐 Keep Your Keys Secure! 🔐**

Change default keys before going to production!

</div>
