# Chat App - Complete Setup Guide

This is a full-stack friends chatting application for Android with:
- **Frontend**: React Native with Expo (Android/iOS compatible)
- **Backend**: Django REST API with real-time messaging support
- **Features**: User authentication, friends management, real-time messaging, message search

## Project Structure

```
ChatApp/
├── frontend/               # React Native Expo app
│   ├── src/
│   │   ├── screens/       # Mobile screens
│   │   ├── services/      # API services
│   │   ├── components/    # UI components
│   │   └── utils/         # Utilities
│   ├── App.js             # Main app component
│   ├── app.json           # Expo configuration
│   └── package.json       # Dependencies
├── backend/               # Django REST API
│   ├── chatproject/       # Django settings
│   ├── chatapp/           # Django app
│   │   ├── models.py      # Database models
│   │   ├── views/         # API views
│   │   ├── urls/          # URL routing
│   │   └── serializers.py # DRF serializers
│   ├── requirements.txt   # Python dependencies
│   └── manage.py          # Django management
└── README.md              # This file
```

## Prerequisites

- **Node.js** 16+
- **Python** 3.8+
- **PostgreSQL** 12+
- **Redis** (for channels support)
- **Expo CLI**: `npm install -g expo-cli`

## Backend Setup

### 1. Create Python Virtual Environment

```bash
cd backend
python -m venv venv
# On Windows:
venv\Scripts\activate
# On macOS/Linux:
source venv/bin/activate
```

### 2. Install Dependencies

```bash
pip install -r requirements.txt
```

### 3. Configure Database & Environment

Create `.env` file in `backend/` directory:

```env
SECRET_KEY=your-secret-key-here
DEBUG=True
ALLOWED_HOSTS=*
DB_NAME=chatapp
DB_USER=postgres
DB_PASSWORD=your_password
DB_HOST=localhost
DB_PORT=5432
CORS_ALLOWED_ORIGINS=http://localhost:19000,http://localhost:19001,http://localhost:3000
```

### 4. Create PostgreSQL Database

```bash
# Using PostgreSQL CLI
psql -U postgres
CREATE DATABASE chatapp;
```

### 5. Run Migrations

```bash
python manage.py migrate
```

### 6. Create Superuser (Admin)

```bash
python manage.py createsuperuser
```

### 7. Run Development Server

```bash
# Using Daphne for WebSocket support
daphne -b 0.0.0.0 -p 8000 chatproject.asgi:application

# Or use standard Django server (without WebSocket):
python manage.py runserver 0.0.0.0:8000
```

The backend will be available at `http://localhost:8000`

### API Endpoints

**Authentication:**
- `POST /api/auth/login/` - Login
- `POST /api/auth/register/` - Register
- `GET /api/auth/profile/` - Get user profile
- `POST /api/auth/logout/` - Logout

**Chats:**
- `GET /api/chats/` - Get chat list
- `POST /api/chats/` - Create/start chat

**Messages:**
- `GET /api/messages/{friend_id}/` - Get messages with friend
- `POST /api/messages/{friend_id}/` - Send message
- `GET /api/messages/search/?q=query` - Search messages

**Friends:**
- `GET /api/friends/` - Get friends list
- `POST /api/friends/` - Add friend
- `DELETE /api/friends/{friend_id}/` - Remove friend

**Users:**
- `GET /api/users/search/?q=query` - Search users

## Frontend Setup

### 1. Install Dependencies

```bash
cd frontend
npm install
```

### 2. Configure Environment

Create `.env` file in `frontend/` directory or modify `.env` from `.env.example`:

```env
REACT_APP_API_URL=http://localhost:8000/api
REACT_APP_WS_URL=ws://localhost:8000
```

### 3. Run Development Server

```bash
# Start Expo development server
npm start

# For Android emulator:
npm run android

# For iOS simulator (macOS only):
npm run ios

# For web:
npm run web
```

## Running Both Servers

### Terminal 1 - Backend:
```bash
cd backend
source venv/bin/activate  # or venv\Scripts\activate on Windows
daphne -b 0.0.0.0 -p 8000 chatproject.asgi:application
```

### Terminal 2 - Frontend:
```bash
cd frontend
npm start
```

## Features

✅ **User Authentication**
- Register with email
- JWT-based login
- Profile management
- Logout

✅ **Friends Management**
- Search and add friends
- Remove friends
- View friends list
- User status (online/offline)

✅ **Real-time Messaging**
- Send/receive messages
- Message history
- Read receipts
- Typing indicators (future)

✅ **Message Search**
- Search in all messages
- Filter by conversation
- Full-text search support

## Tech Stack

### Frontend
- React Native
- Expo
- React Navigation
- Axios (HTTP client)
- Socket.io (real-time communication)

### Backend
- Django 4.2
- Django REST Framework
- PostgreSQL
- Redis + Channels (WebSockets)
- JWT Authentication

## Development Notes

- JWT tokens are stored securely using `expo-secure-store`
- Messages are stored in PostgreSQL with full indexing
- Real-time features use WebSocket connections via Channels
- CORS is configured for mobile development

## Future Enhancements

- [ ] Typing indicators
- [ ] User presence status
- [ ] Message reactions/emojis
- [ ] Group chats
- [ ] File sharing
- [ ] Voice/video calls
- [ ] Message encryption
- [ ] Push notifications
- [ ] Message delete/edit
- [ ] User blocking

## Troubleshooting

### Backend won't start
- Ensure PostgreSQL is running
- Check database credentials in `.env`
- Run migrations: `python manage.py migrate`

### Frontend can't connect to backend
- Verify backend is running on `http://localhost:8000`
- Check CORS configuration in `settings.py`
- Verify `.env` file has correct `REACT_APP_API_URL`

### Messages not storing
- Check PostgreSQL database is accessible
- Verify migrations ran successfully
- Check Django logs for errors

## License

This project is open source and available for personal and educational use.
