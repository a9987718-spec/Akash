# Testing Guide for ChatApp

## Prerequisites Check

Before testing, ensure these are installed:
```bash
# Check Python
python --version  # Should be 3.8+
python3 --version

# Check Node.js
node --version    # Should be 16+
npm --version

# Check PostgreSQL
psql --version    # Should be 12+

# Check Redis (optional but recommended)
redis-cli --version
```

If any are missing, install them:
- **Python**: https://www.python.org/downloads/
- **Node.js**: https://nodejs.org/
- **PostgreSQL**: https://www.postgresql.org/download/
- **Redis**: https://redis.io/download

---

## Backend Testing

### Step 1: Setup Backend Environment

```bash
cd backend

# Create virtual environment
python -m venv venv

# Activate virtual environment
# On Windows:
venv\Scripts\activate
# On macOS/Linux:
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Expected output:
# Successfully installed Django==4.2.0
# Successfully installed djangorestframework==3.14.0
# ... (other packages)
```

### Step 2: Configure Database

```bash
# Create .env file
copy .env.example .env

# Edit .env with PostgreSQL credentials:
# DB_NAME=chatapp
# DB_USER=postgres
# DB_PASSWORD=your_password
# DB_HOST=localhost
# DB_PORT=5432

# Create PostgreSQL database
psql -U postgres
# In PostgreSQL CLI:
CREATE DATABASE chatapp;
\q

# Run migrations
python manage.py migrate

# Expected output:
# Operations to perform:
#   Apply all migrations: admin, auth, chatapp, contenttypes, sessions
# Running migrations:
#   Applying contenttypes.0001_initial... OK
#   Applying auth.0001_initial... OK
# ... (more migrations)
```

### Step 3: Create Test Data

```bash
# Create superuser for admin panel
python manage.py createsuperuser
# Follow prompts for username, email, password

# Create test users
python manage.py create_test_users

# Expected output:
# Created user: alice@test.com
# Created user: bob@test.com
# Created user: charlie@test.com
```

### Step 4: Start Backend Server

```bash
# Option A: With WebSocket support (recommended)
daphne -b 0.0.0.0 -p 8000 chatproject.asgi:application

# Option B: Standard Django server (without WebSocket)
python manage.py runserver 0.0.0.0:8000

# Expected output:
# Starting server at http://0.0.0.0:8000/
# Quit the server with CONTROL-C
```

### Step 5: Test Backend API

Test endpoints in a new terminal using curl or Postman:

#### Register New User
```bash
curl -X POST http://localhost:8000/api/auth/register/ \
  -H "Content-Type: application/json" \
  -d '{
    "email": "testuser@example.com",
    "full_name": "Test User",
    "password": "testpass123"
  }'

# Expected response (201 Created):
# {
#   "access_token": "eyJ0eXAiOiJKV1QiLCJhbGc...",
#   "refresh_token": "eyJ0eXAiOiJKV1QiLCJhbGc...",
#   "user": {
#     "id": 4,
#     "username": "testuser@example.com",
#     "email": "testuser@example.com",
#     "full_name": "Test User"
#   }
# }
```

#### Login User
```bash
curl -X POST http://localhost:8000/api/auth/login/ \
  -H "Content-Type: application/json" \
  -d '{
    "email": "alice@test.com",
    "password": "password123"
  }'

# Expected response (200 OK):
# {
#   "access_token": "...",
#   "refresh_token": "...",
#   "user": {...}
# }
```

#### Get User Profile
```bash
curl -X GET http://localhost:8000/api/auth/profile/ \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"

# Expected response (200 OK):
# {
#   "id": 1,
#   "full_name": "Alice Smith",
#   "email": "alice@test.com",
#   "status": "offline",
#   "created_at": "2024-04-02T10:00:00Z"
# }
```

#### Get Chats
```bash
curl -X GET http://localhost:8000/api/chats/ \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"

# Expected response (200 OK):
# [
#   {
#     "friend_id": 2,
#     "friend_name": "Bob Johnson",
#     "last_message": "Hello!",
#     "unread_count": 0
#   }
# ]
```

#### Search Users
```bash
curl -X GET "http://localhost:8000/api/users/search/?q=bob" \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"

# Expected response (200 OK):
# [
#   {
#     "id": 2,
#     "full_name": "Bob Johnson",
#     "email": "bob@test.com"
#   }
# ]
```

#### Add Friend
```bash
curl -X POST http://localhost:8000/api/friends/ \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"friend_id": 2}'

# Expected response (201 Created):
# {
#   "message": "Friend added successfully",
#   "friend": {
#     "id": 2,
#     "name": "Bob Johnson",
#     "email": "bob@test.com"
#   }
# }
```

#### Send Message
```bash
curl -X POST http://localhost:8000/api/messages/2/ \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"content": "Hello Bob!"}'

# Expected response (201 Created):
# {
#   "id": 1,
#   "sender_id": 1,
#   "sender_name": "Alice Smith",
#   "recipient_id": 2,
#   "content": "Hello Bob!",
#   "is_read": false,
#   "created_at": "2024-04-02T10:30:00Z"
# }
```

#### Get Messages
```bash
curl -X GET http://localhost:8000/api/messages/2/ \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"

# Expected response (200 OK):
# [
#   {
#     "id": 1,
#     "sender_id": 1,
#     "sender_name": "Alice Smith",
#     "recipient_id": 2,
#     "content": "Hello Bob!",
#     "is_read": true,
#     "created_at": "2024-04-02T10:30:00Z"
#   }
# ]
```

#### Search Messages
```bash
curl -X GET "http://localhost:8000/api/messages/search/?q=hello" \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"

# Expected response (200 OK):
# [
#   {
#     "id": 1,
#     "sender_id": 1,
#     "sender_name": "Alice Smith",
#     "recipient_id": 2,
#     "content": "Hello Bob!",
#     "is_read": true,
#     "created_at": "2024-04-02T10:30:00Z"
#   }
# ]
```

### Backend Test Checklist

- [ ] Python virtual environment created
- [ ] All dependencies installed successfully
- [ ] Database migrations applied
- [ ] Test users created
- [ ] Backend server starts without errors
- [ ] Admin panel accessible at http://localhost:8000/admin
- [ ] Register endpoint works (201 Created)
- [ ] Login endpoint works (200 OK)
- [ ] Profile endpoint works (200 OK)
- [ ] Chat list endpoint works (200 OK)
- [ ] Friend search works (200 OK)
- [ ] Add friend works (201 Created)
- [ ] Send message works (201 Created)
- [ ] Get messages works (200 OK)
- [ ] Search messages works (200 OK)

---

## Frontend Testing

### Step 1: Install Dependencies

```bash
cd frontend

npm install

# Expected output:
# added 500+ packages, and audited 600+ packages in 2m
# found 0 vulnerabilities
```

### Step 2: Configure Environment

```bash
# Copy environment file
copy .env.example .env

# Update if backend is not on localhost:
# REACT_APP_API_URL=http://localhost:8000/api
```

### Step 3: Start Development Server

```bash
npm start

# Expected output:
# Expo DevTools is running at http://localhost:19000
# Tunnel URL: exp://...
# 
# ▌ Press 'a' to open Android
# ▌ Press 'i' to open iOS
# ▌ Press 'w' to open web
# ▌ Press 'r' to reload
# ▌ Press 'q' to quit
```

### Step 4: Run on Android

```bash
# Option A: Android Emulator
npm run android

# Option B: Physical Device
# 1. Install Expo Go from Google Play Store
# 2. Scan QR code from terminal
# 3. App opens in Expo Go

# Expected: App loads and shows login screen
```

### Frontend Test Checklist

- [ ] npm install completes without errors
- [ ] npm start runs successfully
- [ ] Can scan QR code with Expo Go
- [ ] App loads without crashing
- [ ] Login screen displays correctly
- [ ] Can register new account
- [ ] Can login with test account
- [ ] Chat list screen displays
- [ ] Can view friends list
- [ ] Can search for users
- [ ] Can add friends
- [ ] Can open chat with friend
- [ ] Can send messages
- [ ] Can see message history
- [ ] Can search messages
- [ ] Profile screen shows user info
- [ ] Can logout

---

## Integration Testing

### Full User Flow Test

1. **Backend Running**: ✓ Server at http://localhost:8000
2. **Frontend Running**: ✓ Expo at http://localhost:19000

#### Test Scenario 1: New User Registration & Chat
```
1. User1: Register → alice@example.com / password123
2. User1: Login successfully
3. User1: Search for bob@test.com
4. User1: Add bob as friend
5. User1: Open chat with bob
6. User1: Send "Hello Bob!"
7. User1: Send "How are you?"
8. User1: Search messages for "hello"
9. User1: Verify messages appear
10. User1: Logout
```

#### Test Scenario 2: Existing User Login & Messaging
```
1. User2: Login with alice@test.com / password123
2. User2: View chat list
3. User2: Open existing chat
4. User2: See message history
5. User2: Send reply "Hi Alice!"
6. User2: See both messages
7. User2: Go to Friends tab
8. User2: See alice in friends list
9. User2: View profile
10. User2: Logout
```

---

## Database Testing

### Check Database State

```bash
# Connect to PostgreSQL
psql -U postgres -d chatapp

# Check tables created
\dt

# Expected tables:
# - auth_user
# - auth_group
# - chatapp_profile
# - chatapp_friend
# - chatapp_message
# - ... (other Django tables)

# Check users
SELECT * FROM auth_user;

# Check messages
SELECT * FROM chatapp_message;

# Check friends
SELECT * FROM chatapp_friend;

# Exit
\q
```

---

## Performance Testing

### Load Test Example

```bash
# Send multiple messages quickly
for i in {1..10}; do
  curl -X POST http://localhost:8000/api/messages/2/ \
    -H "Authorization: Bearer YOUR_TOKEN" \
    -H "Content-Type: application/json" \
    -d "{\"content\": \"Message $i\"}"
  sleep 1
done

# Verify all messages were saved
curl -X GET http://localhost:8000/api/messages/2/ \
  -H "Authorization: Bearer YOUR_TOKEN"
```

---

## Troubleshooting

### Backend Issues

| Problem | Solution |
|---------|----------|
| `ModuleNotFoundError: No module named 'django'` | Run `pip install -r requirements.txt` |
| `psycopg2: error: could not connect to server` | Check PostgreSQL is running: `psql -U postgres` |
| `error: database "chatapp" does not exist` | Run: `psql -U postgres -c "CREATE DATABASE chatapp;"` |
| `Connection refused` on port 8000 | Change port: `daphne -b 0.0.0.0 -p 8001 ...` |

### Frontend Issues

| Problem | Solution |
|---------|----------|
| `npm: command not found` | Install Node.js from nodejs.org |
| `Module not found` | Delete `node_modules` and run `npm install` again |
| `Cannot connect to localhost:8000` | Update `REACT_APP_API_URL` in `.env` to your machine's IP |
| `Expo Go won't load QR code` | Ensure backend is running first |

---

## Automated Testing

### Run Backend Tests

```bash
python manage.py test

# Expected output:
# Creating test database for alias 'default'...
# System check identified no issues (0 silenced).
# test_send_message (chatapp.tests.MessageTest) ... ok
# test_user_registration (chatapp.tests.AuthenticationTest) ... ok
# ...
# Ran X tests in 0.123s
# OK
```

---

## Success Criteria

### Backend ✅
- [x] All endpoints return correct HTTP status codes
- [x] Authentication works with JWT
- [x] Messages saved to database
- [x] Friends management functional
- [x] No errors in server logs

### Frontend ✅
- [x] App launches without crashing
- [x] Navigation between screens works
- [x] Forms validate input
- [x] API calls succeed
- [x] Messages display correctly

### Integration ✅
- [x] Backend and frontend communicate properly
- [x] Real-time messaging works
- [x] User data persists in database
- [x] No CORS errors
- [x] Full chat workflow functions

---

## Next Steps

1. ✅ Complete all test checklists
2. ✅ Fix any issues found
3. ✅ Test with multiple users
4. ✅ Test WebSocket real-time features
5. ✅ Deploy to production

Congratulations! Your ChatApp is ready for testing! 🎉
