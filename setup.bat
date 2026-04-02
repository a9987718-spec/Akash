@echo off
echo 🚀 ChatApp Setup Script
echo ======================

REM Backend Setup
echo.
echo 📦 Setting up Backend...
cd backend

REM Check Python
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Python is required but not installed.
    exit /b 1
)

REM Create virtual environment
python -m venv venv
call venv\Scripts\activate.bat

REM Install dependencies
pip install -r requirements.txt

REM Migrations
echo 🗄️  Running database migrations...
python manage.py migrate

REM Create superuser
set /p CREATE_SUPERUSER="Create a superuser? (y/n): "
if /i "%CREATE_SUPERUSER%"=="y" (
    python manage.py createsuperuser
)

REM Create test users
set /p CREATE_TEST_USERS="Create test users? (y/n): "
if /i "%CREATE_TEST_USERS%"=="y" (
    python manage.py create_test_users
)

cd ..

REM Frontend Setup
echo.
echo 📱 Setting up Frontend...
cd frontend

REM Check Node.js
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js is required but not installed.
    exit /b 1
)

REM Install dependencies
npm install

REM Copy environment file
if not exist .env (
    copy .env.example .env
    echo ✅ Created .env file. Please update with your settings.
)

cd ..

echo.
echo ✅ Setup complete!
echo.
echo 📝 Next steps:
echo 1. Update backend\.env with your database credentials
echo 2. Run: cd backend && venv\Scripts\activate && daphne -b 0.0.0.0 -p 8000 chatproject.asgi:application
echo 3. In another terminal, run: cd frontend && npm start
echo.
echo For detailed instructions, see QUICKSTART.md
pause
