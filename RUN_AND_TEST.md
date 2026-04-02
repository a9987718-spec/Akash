# 🚀 Run & Test Your App NOW - Simple Steps

## Prerequisites (5 minutes)

### Check if installed:
```bash
# Open PowerShell/Terminal and check each:

python --version          # Need 3.8+
node --version            # Need 16+ 
npm --version             # Usually comes with Node
psql --version            # Need 12+
```

If any are missing, install from:
- Python: https://www.python.org/downloads/
- Node.js: https://nodejs.org/
- PostgreSQL: https://www.postgresql.org/download/

---

## Step 1: Create Database (2 minutes)

```bash
# Open PostgreSQL Command Line
psql -U postgres

# In the PostgreSQL prompt, type:
CREATE DATABASE chatapp;

# Then exit:
\q
```

---

## Step 2: Setup & Run Backend (5 minutes)

### Open Terminal #1
```bash
# Navigate to project
cd C:\Users\Hi\Downloads\ChatApp\backend

# Create Python environment
python -m venv venv

# Activate it
venv\Scripts\activate

# Install Python packages
pip install -r requirements.txt

# Apply database changes
python manage.py migrate

# Create test users (alice, bob, charlie)
python manage.py create_test_users

# START THE SERVER
daphne -b 0.0.0.0 -p 8000 chatproject.asgi:application
```

**Expected Output:**
```
System check identified no issues (0 silenced).
Started server at http://0.0.0.0:8000/
```

✅ **Leave this running!**

---

## Step 3: Setup & Run Frontend (3 minutes)

### Open Terminal #2 (Keep Terminal #1 running!)
```bash
# Navigate to frontend
cd C:\Users\Hi\Downloads\ChatApp\frontend

# Install Node packages
npm install

# START THE FRONTEND
npm start
```

**Expected Output:**
```
Expo DevTools is running at http://localhost:19000/
Press 'a' to open Android
Press 'i' to open iOS  
Press 'w' to open web
Press 'r' to reload
Press 'q' to quit
```

✅ **Leave this running too!**

---

## Step 4: Open App on Android (2 minutes)

### Option A: Android Emulator (Easy)
```bash
# In Terminal #2, press 'a'
a
```

### Option B: Physical Device (Your Phone)
1. Install "Expo Go" from Google Play Store
2. Open Expo Go on your phone
3. Scan the QR code shown in Terminal #2
4. App opens on your phone!

---

## Step 5: Test the App (10 minutes)

### First Test: Login with Existing User
1. Open app
2. You see **Login Screen**
3. Enter: `alice@test.com`
4. Password: `password123`
5. Click **Login**
6. ✅ You're in! See chat list

### Second Test: Send a Message
1. From home, go to **Friends** tab
2. Search for **"bob"**
3. Click **+ Add Bob**
4. Go to **Chats** tab
5. Click on **Bob**
6. Type: **"Hello Bob!"**
7. Send message
8. ✅ See your message appear

### Third Test: Logout & Login as Different User
1. Go to **Profile** tab
2. Click **Logout**
3. Back at login screen
4. Login with: `bob@test.com` / `password123`
5. ✅ You're logged in as Bob
6. Go to **Chats** - see your chat with Alice
7. See message from Alice: **"Hello Bob!"**
8. Reply: **"Hi Alice!"**

### Fourth Test: API with Postman (Optional)

1. Open Postman
2. Import: `ChatApp_Postman_Collection.json` (in main folder)
3. Set variable: `base_url` = `http://localhost:8000`
4. Upload variables: `access_token` (get from login response)
5. Test any endpoint!

---

## That's It! 🎉

You successfully:
- ✅ Set up the database
- ✅ Started the backend API
- ✅ Started the frontend app
- ✅ Logged in
- ✅ Sent messages
- ✅ Tested with multiple users

---

## Need Help?

### Backend won't start?
```bash
# Kill previous instance on port 8000
netstat -ano | findstr :8000
taskkill /PID <PID> /F

# Or use different port
daphne -b 0.0.0.0 -p 8001 chatproject.asgi:application
```

### Frontend won't connect?
```bash
# Update .env in frontend folder:
REACT_APP_API_URL=http://YOUR_COMPUTER_IP:8000/api

# Get your IP:
ipconfig
# Look for "IPv4 Address" under your network connection
```

### App crashes?
```bash
# In Terminal #2:
# Clear cache and reinstall
rm -r node_modules
npm install
npm start
```

### Port already in use?
```bash
# Find what's using port 8000
netstat -ano | findstr :8000

# Kill it
taskkill /PID <PID> /F
```

---

## 🎯 Complete Features Ready to Use

✅ **User Accounts**
- Register new users
- Login securely
- User profiles
- Logout

✅ **Friends**
- Search users
- Add/remove friends
- Friends list
- User status

✅ **Messages**
- Send/receive messages
- Message history
- Message search
- Real-time updates

✅ **Navigation**
- Tab-based UI
- Easy switching between screens
- Back buttons
- Intuitive flow

---

## 📚 More Documentation

See these files for detailed info:
- `README.md` - Full documentation
- `TESTING_GUIDE.md` - Detailed testing procedures
- `TESTING_CHECKLIST.md` - Complete checklist
- `QUICKSTART.md` - Another quick start guide
- `ARCHITECTURE.md` - System design details

---

## 🚀 Next Steps

1. ✅ Run these steps (10 minutes)
2. Explore all features in the app
3. Try with 2 devices/browsers
4. Review `TESTING_CHECKLIST.md`
5. Fix any issues found
6. Deploy to production (see README.md)

---

**Your ChatApp is ready to go! Enjoy! 🎊**
