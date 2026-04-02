# Quick Start Guide

## 🚀 Get Started Quickly

### Prerequisites
- Node.js 16+
- Python 3.8+
- PostgreSQL 12+
- Redis 5+ (optional but recommended for real-time features)
- Git

### Backend Setup (5 minutes)

1. **Open Terminal & Navigate to Backend**
   ```bash
   cd ChatApp/backend
   ```

2. **Create Virtual Environment**
   ```bash
   python -m venv venv
   source venv/bin/activate  # On Windows: venv\Scripts\activate
   ```

3. **Install Dependencies**
   ```bash
   pip install -r requirements.txt
   ```

4. **Setup Database**
   ```bash
   # Create PostgreSQL database
   psql -U postgres -c "CREATE DATABASE chatapp;"
   ```

5. **Configure Environment**
   ```bash
   cp .env.example .env
   # Edit .env with your database credentials (if needed)
   ```

6. **Run Migrations**
   ```bash
   python manage.py migrate
   ```

7. **Create Admin User**
   ```bash
   python manage.py createsuperuser
   ```

8. **Create Test Users (Optional)**
   ```bash
   python manage.py create_test_users
   ```

9. **Start Backend Server**
   ```bash
   daphne -b 0.0.0.0 -p 8000 chatproject.asgi:application
   ```

   Backend will run at: **http://localhost:8000**

### Frontend Setup (5 minutes)

1. **Open New Terminal & Navigate to Frontend**
   ```bash
   cd ChatApp/frontend
   ```

2. **Install Dependencies**
   ```bash
   npm install
   ```

3. **Configure Environment**
   ```bash
   cp .env.example .env
   ```

4. **Start Development Server**
   ```bash
   npm start
   ```

5. **Run on Android**
   - **Option A: Android Emulator**
     ```bash
     npm run android
     ```
   - **Option B: Physical Device**
     - Install "Expo Go" app from Google Play
     - Scan the QR code shown in terminal

## 📱 Using the App

### Default Test Accounts
```
Email: alice@test.com
Password: password123

Email: bob@test.com
Password: password123

Email: charlie@test.com
Password: password123
```

### Features
- ✅ Create account or login
- ✅ Search and add friends
- ✅ Send and receive messages in real-time
- ✅ View message history
- ✅ Search messages
- ✅ View friends list
- ✅ User profile management

## 🛠️ Common Issues

| Issue | Solution |
|-------|----------|
| "Cannot connect to localhost" | Update `REACT_APP_API_URL` in `.env` to your machine's IP |
| "Database does not exist" | Run `psql -U postgres -c "CREATE DATABASE chatapp;"` |
| "Port already in use" | Change port: `daphne -b 0.0.0.0 -p 8001 chatproject.asgi:application` |
| "Module not found" | Delete `node_modules` and `package-lock.json`, then run `npm install` |

## 📁 Project Structure

```
ChatApp/
├── frontend/              # React Native Mobile App
│   ├── src/
│   │   ├── screens/      # Login, Chat, Friends, Profile
│   │   ├── services/     # API Calls
│   │   └── components/   # Reusable UI Components
│   ├── App.js            # Main Navigation
│   └── package.json
│
├── backend/              # Django REST API
│   ├── chatproject/      # Django Config
│   ├── chatapp/          # Main App
│   │   ├── models.py     # Database Models
│   │   ├── views/        # API Views
│   │   ├── urls/         # URL Routes
│   │   └── serializers.py # Data Serialization
│   └── manage.py
│
├── README.md             # Full Documentation
└── QUICKSTART.md         # This File
```

## 📚 Documentation

- **Full Setup**: See [README.md](README.md)
- **Backend Setup**: See [backend/SETUP.md](backend/SETUP.md)
- **Frontend Setup**: See [frontend/SETUP.md](frontend/SETUP.md)

## 🔌 API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/api/auth/login/` | Login user |
| POST | `/api/auth/register/` | Register new user |
| GET | `/api/auth/profile/` | Get user profile |
| GET | `/api/chats/` | Get chat list |
| GET | `/api/messages/{friend_id}/` | Get messages |
| POST | `/api/messages/{friend_id}/` | Send message |
| GET | `/api/friends/` | Get friends list |
| POST | `/api/friends/` | Add friend |
| GET | `/api/users/search/` | Search users |

## 🎯 Next Steps

1. Start the backend server
2. Start the frontend development server
3. Open the app in Expo Go or Android Emulator
4. Register a new account or use test credentials
5. Start chatting with friends!

## ❓ Need Help?

- Check the [README.md](README.md) for detailed documentation
- Review error messages in terminal for specific issues
- Ensure all prerequisites are installed correctly
- Verify database connection and Redis compatibility

Happy coding! 🎉
