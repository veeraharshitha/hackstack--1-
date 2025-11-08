@echo off
echo ========================================
echo Complaint Management System - Setup
echo ========================================
echo.

echo Installing root dependencies...
call npm install
echo.

echo Installing backend dependencies...
cd backend
call npm install
cd ..
echo.

echo Installing frontend dependencies...
cd frontend
call npm install
cd ..
echo.

echo ========================================
echo Setup Complete!
echo ========================================
echo.
echo Next steps:
echo 1. Create backend/.env file (see backend/.env.example)
echo 2. Start MongoDB
echo 3. Run: npm run dev
echo.
pause
