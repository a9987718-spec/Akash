# ChatApp - Manual Testing Checklist

## 🎯 Complete Testing Workflow

### Phase 1: Pre-Testing Setup ✓

Before you start, ensure:
```
☐ Python 3.8+ installed
☐ Node.js 16+ installed  
☐ PostgreSQL 12+ installed
☐ Postman installed (optional, for API testing)
☐ Android emulator or device ready
```

**Download links if needed:**
- Python: https://www.python.org/downloads/
- Node.js: https://nodejs.org/en/download/
- PostgreSQL: https://www.postgresql.org/download/
- Postman: https://www.postman.com/downloads/
- Expo Go (Android): Google Play Store

---

## Phase 2: Backend Setup & Testing

### Backend Installation
```bash
cd ChatApp/backend

# Create virtual environment
python -m venv venv
venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Setup database
psql -U postgres -c "CREATE DATABASE chatapp;"

# Apply migrations
python manage.py migrate

# Create test users
python manage.py create_test_users

# Start server
daphne -b 0.0.0.0 -p 8000 chatproject.asgi:application
# or: python manage.py runserver
```

### Backend Testing Checklist

#### 1. Server Status
- [ ] Server starts at http://localhost:8000
- [ ] No error messages in console
- [ ] Can access Django admin at http://localhost:8000/admin

#### 2. User Registration (Test New Account)
**Test Endpoint**: `POST /api/auth/register/`

Using Postman or curl:
```json
{
  "email": "testuser@example.com",
  "full_name": "Test User",
  "password": "testpass123"
}
```

Expected Results:
- [ ] Returns 201 Created
- [ ] Contains access_token
- [ ] Contains refresh_token
- [ ] User appears in database

#### 3. User Login (Test Credentials)
**Test Endpoint**: `POST /api/auth/login/`

Test with existing user:
```json
{
  "email": "alice@test.com",
  "password": "password123"
}
```

Expected Results:
- [ ] Returns 200 OK
- [ ] Response includes access_token
- [ ] Token can be used for subsequent requests
- [ ] Invalid credentials return 401

#### 4. User Profile
**Test Endpoint**: `GET /api/auth/profile/`

Headers: `Authorization: Bearer {access_token}`

Expected Results:
- [ ] Returns 200 OK
- [ ] Shows correct user information
- [ ] Shows user status (online/offline)

#### 5. Chat List
**Test Endpoint**: `GET /api/chats/`

Headers: `Authorization: Bearer {access_token}`

Expected Results:
- [ ] Returns 200 OK
- [ ] Returns list of chats
- [ ] Each chat shows friend name, last message, unread count

#### 6. User Search
**Test Endpoint**: `GET /api/users/search/?q=bob`

Headers: `Authorization: Bearer {access_token}`

Expected Results:
- [ ] Returns 200 OK
- [ ] Returns matching users
- [ ] Excludes current user
- [ ] Shows user email and full name

#### 7. Add Friend
**Test Endpoint**: `POST /api/friends/`

Headers: `Authorization: Bearer {access_token}`

Body:
```json
{
  "friend_id": 2
}
```

Expected Results:
- [ ] Returns 201 Created
- [ ] Confirms friend was added
- [ ] Both users now see each other as friends

#### 8. Get Friends List
**Test Endpoint**: `GET /api/friends/`

Headers: `Authorization: Bearer {access_token}`

Expected Results:
- [ ] Returns 200 OK
- [ ] Shows all friends
- [ ] Each friend shows status
- [ ] Empty if no friends

#### 9. Send Message
**Test Endpoint**: `POST /api/messages/2/`

Headers: `Authorization: Bearer {access_token}`

Body:
```json
{
  "content": "Hello, this is a test message!"
}
```

Expected Results:
- [ ] Returns 201 Created
- [ ] Message content saved correctly
- [ ] Message has sender and recipient
- [ ] Timestamp is recorded

#### 10. Get Messages
**Test Endpoint**: `GET /api/messages/2/?limit=50`

Headers: `Authorization: Bearer {access_token}`

Expected Results:
- [ ] Returns 200 OK
- [ ] Shows message history with friend
- [ ] Messages ordered by date
- [ ] Includes sender name
- [ ] Shows read/unread status

#### 11. Search Messages
**Test Endpoint**: `GET /api/messages/search/?q=hello`

Headers: `Authorization: Bearer {access_token}`

Expected Results:
- [ ] Returns 200 OK
- [ ] Only returns messages matching query
- [ ] Can search across all conversations
- [ ] Can optionally filter by friend_id

#### 12. Remove Friend
**Test Endpoint**: `DELETE /api/friends/2/`

Headers: `Authorization: Bearer {access_token}`

Expected Results:
- [ ] Returns 200 OK
- [ ] Friendship removed
- [ ] Both users no longer see each other

#### 13. Database Verification

```bash
# Connect to database
psql -U postgres -d chatapp

# Check users
SELECT * FROM auth_user;

# Check messages table
SELECT COUNT(*) FROM chatapp_message;
\d chatapp_message

# Check friends table
SELECT * FROM chatapp_friend;

# Exit
\q
```

- [ ] All test messages saved to database
- [ ] User relationships correct
- [ ] Message counts accurate

---

## Phase 3: Frontend Setup & Testing

### Frontend Installation
```bash
cd ChatApp/frontend

npm install

# Start development server
npm start

# For Android: npm run android
# For Expo Go: Scan QR code from terminal
```

### Frontend Testing Checklist

#### 1. App Startup
- [ ] npm start completes successfully
- [ ] Development server running at http://localhost:19000
- [ ] QR code displayed in terminal
- [ ] No console errors

#### 2. Screen Loading
- [ ] App loads without crashing
- [ ] Splash screen appears briefly
- [ ] Login screen displays correctly
- [ ] All UI elements visible

#### 3. Login Screen
- [ ] Email input field works
- [ ] Password input field works (masked)
- [ ] Login button clickable
- [ ] "Don't have account?" link visible

#### 4. Registration Screen
- [ ] Can navigate from login screen
- [ ] Full name input works
- [ ] Email input works
- [ ] Password input works (masked)
- [ ] Confirm password input works
- [ ] "Already have account?" link visible

#### 5. Registration Flow
Test with new account:
- [ ] Fill in all fields with valid data
- [ ] Click Register button
- [ ] Should show success message
- [ ] Should redirect to login
- [ ] Can login with new credentials

#### 6. Login Flow
Test with alice@test.com / password123:
- [ ] Enter email and password
- [ ] Click Login button
- [ ] Loading indicator appears
- [ ] Successfully navigates to Home screen
- [ ] No error messages

#### 7. Home Screen (Tab Navigation)
- [ ] Three tabs visible: Chats, Friends, Profile
- [ ] Active tab highlighted
- [ ] Can switch between tabs smoothly
- [ ] Each tab shows correct content

#### 8. Chat List Screen
- [ ] Displays list of active chats
- [ ] Each chat shows friend name
- [ ] Last message preview visible
- [ ] Unread message badge shows (if any)
- [ ] Can pull to refresh
- [ ] Empty state shows if no chats

#### 9. Friends Screen
- [ ] Displays list of friends
- [ ] Search bar visible at top
- [ ] Friend names and status shown
- [ ] Can scroll through friend list
- [ ] Remove button visible for each friend
- [ ] Empty state shows if no friends

#### 10. Search Users
- [ ] Can type in search box
- [ ] Search results appear within 2 characters minimum
- [ ] Shows matching users with email
- [ ] Can add users from search results
- [ ] Added users appear in friends list

#### 11. Add Friend
- [ ] Click add button on search result
- [ ] Shows success confirmation
- [ ] New friend appears in friends list
- [ ] Can now start chat with friend

#### 12. Chat Detail Screen
From chat list or friends screen:
- [ ] Can open a chat
- [ ] Shows chat header with friend name
- [ ] Go back button works
- [ ] Message history loads
- [ ] Each message shows content and time

#### 13. Send Messages
- [ ] Message input field visible
- [ ] Can type message
- [ ] Send button appears
- [ ] Message sends successfully
- [ ] Message appears in chat (blue, right side)
- [ ] Recipient message appears after (gray, left side)
- [ ] Timestamp shows on message
- [ ] Multiple messages display correctly
- [ ] Can scroll through message history

#### 14. Message Search
- [ ] Search bar visible in messages
- [ ] Can search for message content
- [ ] Only matching messages shown
- [ ] Can clear search to see all
- [ ] Search works across conversations

#### 15. Profile Screen
- [ ] User avatar appears
- [ ] User full name shows correctly
- [ ] User email displays
- [ ] Member since date shown
- [ ] Logout button visible
- [ ] All info matches backend profile

#### 16. Logout
- [ ] Click logout button
- [ ] Confirmation dialog appears (optional)
- [ ] Returns to login screen
- [ ] Token cleared from storage
- [ ] Cannot access protected screens without logging back in

#### 17. Error Handling
Test error scenarios:
- [ ] Invalid login shows error message
- [ ] Empty form submission shows validation error
- [ ] Network timeout handled gracefully
- [ ] Error messages clear and understandable

---

## Phase 4: Integration Testing

### End-to-End User Scenarios

#### Scenario 1: Complete Chat Flow
1. [ ] Start with Alice (alice@test.com)
2. [ ] Login successfully
3. [ ] View friends list
4. [ ] Search for and find Bob (bob@test.com)
5. [ ] Add Bob as friend
6. [ ] Open chat with Bob
7. [ ] Send message "Hi Bob!"
8. [ ] See message in chat
9. [ ] Send another message
10. [ ] Search for sent message
11. [ ] Message appears in search
12. [ ] Logout

#### Scenario 2: Receive Messages (Simulate with 2 Devices/Browser)
1. [ ] Device A: Login as Alice
2. [ ] Device B: Login as Bob  
3. [ ] Device A: Open chat with Bob
4. [ ] Device A: Send message "Hello Bob"
5. [ ] Device B: Verify message received
6. [ ] Device B: Reply "Hello Alice"
7. [ ] Device A: Verify reply received
8. [ ] Both devices show same message history

#### Scenario 3: Friends Management
1. [ ] Login as Alice
2. [ ] View friends (should see list)
3. [ ] Add Charlie as friend
4. [ ] Verify Charlie in friends list
5. [ ] Remove Bob from friends
6. [ ] Verify Bob no longer in list
7. [ ] Search for Bob (should still find in search)
8. [ ] Add Bob back as friend

#### Scenario 4: Data Persistence
1. [ ] Send multiple messages
2. [ ] Close app
3. [ ] Reopen app
4. [ ] Login again
5. [ ] All previous messages still visible
6. [ ] Friends list unchanged
7. [ ] Chat history preserved

---

## Phase 5: Performance Testing

### Stress Testing Checklist
- [ ] Send 10+ messages quickly - all save
- [ ] Load 50+ message history - loads smoothly
- [ ] Search with various keywords - responds quickly
- [ ] Switch tabs rapidly - no lag
- [ ] Add multiple friends - list updates smoothly

### Load Time Checks
- [ ] Login: < 3 seconds
- [ ] Load chat list: < 2 seconds
- [ ] Send message: < 1 second
- [ ] Load friend list: < 2 seconds
- [ ] Search users: < 2 seconds

---

## Phase 6: Final Verification

### Critical Features
- [ ] ✅ Registration works
- [ ] ✅ Login works
- [ ] ✅ Send/receive messages
- [ ] ✅ Friends management
- [ ] ✅ Message search
- [ ] ✅ User profiles
- [ ] ✅ Logout works
- [ ] ✅ Persistent data

### Security
- [ ] ✅ Passwords hashed
- [ ] ✅ JWT tokens used
- [ ] ✅ No sensitive data in logs
- [ ] ✅ Cannot access others' messages
- [ ] ✅ CORS properly configured

### UI/UX
- [ ] ✅ Intuitive navigation
- [ ] ✅ Clear error messages
- [ ] ✅ Loading indicators shown
- [ ] ✅ Buttons properly labeled
- [ ] ✅ Responsive design

---

## 🎉 Testing Complete!

When all checkboxes are checked:

✅ **Backend**: Fully functional and tested
✅ **Frontend**: Fully functional and tested
✅ **Integration**: All components working together
✅ **Performance**: Meets requirements
✅ **Security**: Properly implemented

---

## 🐛 Issue Tracking Template

If you find an issue:

```
[ ] Critical  [ ] High  [ ] Medium  [ ] Low

Title: [Brief description]

Steps to Reproduce:
1. [First step]
2. [Second step]
3. [Third step]

Expected Result:
[What should happen]

Actual Result:
[What actually happened]

Environment:
- Backend: Running/Not running
- Frontend: Running/Not running
- OS: Windows/Mac/Linux
- Browser/Device: [Details]
```

---

**Ready to test? Start with Phase 2! 🚀**
