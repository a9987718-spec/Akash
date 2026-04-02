# Architecture & Design Documentation

## System Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                        React Native App                          │
│                    (Android/iOS via Expo)                        │
│                                                                   │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐              │
│  │   Login     │  │   Chat      │  │  Friends    │              │
│  │  Register   │  │   Screen    │  │   Screen    │              │
│  └─────────────┘  └─────────────┘  └─────────────┘              │
│         ▲                 ▲                ▲                      │
│         └─────────────────┴────────────────┘                     │
│                       │                                          │
│          ┌────────────▼──────────────────┐                      │
│          │   API Service Layer           │                      │
│          │  (axios + websocket)          │                      │
│          └────────────┬───────────────────┘                     │
└───────────────────────┼──────────────────────────────────────────┘
                        │ HTTPS/WSS
                        ▼
┌─────────────────────────────────────────────────────────────────┐
│                   Django REST API                                │
│                   (Daphne ASGI Server)                           │
│                                                                   │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐          │
│  │  Auth APIs   │  │  Chat APIs   │  │  Message     │          │
│  │  /auth/      │  │  /chats/     │  │  APIs        │          │
│  │              │  │              │  │  /messages/  │          │
│  └──────────────┘  └──────────────┘  └──────────────┘          │
│         ▲                 ▲                ▲                      │
│         └─────────────────┴────────────────┘                     │
│                       │                                          │
│          ┌────────────▼──────────────────┐                      │
│          │  WebSocket Consumer Layer     │                      │
│          │  (Real-time Messaging)        │                      │
│          └────────────┬───────────────────┘                     │
└───────────────────────┼──────────────────────────────────────────┘
                        │
        ┌───────────────┼───────────────┐
        ▼               ▼               ▼
   ┌─────────┐    ┌──────────┐   ┌──────────┐
   │PostgreSQL    │  Redis   │   │ Channels │
   │ Database     │ (Cache)  │   │ Layer    │
   └─────────┘    └──────────┘   └──────────┘
```

## Data Models

### User
```
- id (PK)
- username (unique, email-based)
- email (unique)
- first_name
- last_name
- password (hashed)
- date_joined
- last_login
```

### Profile
```
- id (PK)
- user (FK User)
- status (online/offline/away)
- last_seen (DateTime)
- created_at
- updated_at
```

### Friend
```
- id (PK)
- user (FK User)
- friend (FK User)
- created_at
- unique_together(user, friend)
```

### Message
```
- id (PK)
- sender (FK User)
- recipient (FK User)
- content (TextField)
- is_read (Boolean)
- created_at
- updated_at
- indexes: 
  - (sender, recipient, created_at)
  - (recipient, is_read)
```

## API Endpoints

### Authentication
- `POST /api/auth/login/` - User login
- `POST /api/auth/register/` - User registration
- `GET /api/auth/profile/` - Get current user profile
- `POST /api/auth/logout/` - User logout

### Chats
- `GET /api/chats/` - Get all chats with last message preview
- `POST /api/chats/` - Create/start new chat

### Messages
- `GET /api/messages/{friend_id}/` - Get message history
- `POST /api/messages/{friend_id}/` - Send new message
- `GET /api/messages/search/?q=query` - Search messages

### Friends
- `GET /api/friends/` - Get friends list
- `POST /api/friends/` - Add friend
- `DELETE /api/friends/{friend_id}/` - Remove friend

### Users
- `GET /api/users/search/?q=query` - Search users by email/name

## Authentication Flow

1. **User Registration**
   - POST `/api/auth/register/` with email, password, full_name
   - Returns: access_token, refresh_token, user_data
   - Token stored in secure storage

2. **User Login**
   - POST `/api/auth/login/` with email, password
   - Returns: access_token, refresh_token, user_data
   - Token stored in secure storage

3. **Subsequent Requests**
   - All requests include Authorization header: `Bearer {token}`
   - Server validates token on each request

4. **Token Refresh**
   - Refresh token used to get new access token when expired
   - Prevents frequent re-authentication

## Frontend Navigation

```
App Root
├── Auth Stack (if not logged in)
│   ├── LoginScreen
│   └── RegisterScreen
└── App Stack (if logged in)
    ├── Home (Tab Navigator)
    │   ├── ChatList Tab
    │   ├── Friends Tab
    │   └── Profile Tab
    └── ChatDetail Screen (from chat list)
```

## Real-time Features (WebSocket)

### Connection
```
WebSocket: ws://localhost:8000/ws/chat/{friend_id}/
```

### Message Flow
```
Client sends: {"message": "Hello"}
↓
Server receives & saves to DB
↓
Server broadcasts to both users
↓
Client receives & displays in UI
```

### Channel Groups
Users are grouped by conversation: `chat_{user1_id}_{user2_id}`

## Security Considerations

1. **JWT Authentication**: Tokens expire after 24 hours
2. **Token Storage**: Stored in secure device storage
3. **CORS**: Configured for mobile & web clients
4. **Database**: Use PostgreSQL in production
5. **HTTPS**: Use HTTPS in production (not HTTP)
6. **Password Hashing**: Django's built-in password hasher

## Performance Optimizations

1. **Message Indexing**: Database indexes on (sender, recipient, created_at)
2. **Read Status Indexing**: Indexes for quick unread count queries
3. **Pagination**: Message history limited to 50 most recent
4. **Caching**: Redis for session and real-time data
5. **Connection Pooling**: Database connection pooling

## Scalability Plan

### Current Setup (Development)
- Single server deployment
- SQLite or PostgreSQL
- Local file storage

### Production Scaling
1. **API Layer**: Use Gunicorn + Nginx
2. **WebSocket**: Scale with multiple Daphne instances behind Redis
3. **Database**: PostgreSQL with replication
4. **Cache**: Redis cluster
5. **CDN**: For static assets
6. **Message Queue**: Celery for async tasks
7. **Load Balancer**: Distribute traffic

## Error Handling

### Client Side
- Try-catch blocks for all API calls
- User-friendly error messages
- Retry logic for failed requests
- Network connectivity checks

### Server Side
- 400: Bad request (validation)
- 401: Unauthorized (auth required or invalid)
- 403: Forbidden (permission denied)
- 404: Not found (resource doesn't exist)
- 500: Server error (database/server issues)

## Testing Strategy

### Unit Tests
- Model tests (Profile, Message, Friend)
- Serializer tests
- Utility function tests

### Integration Tests
- API endpoint tests
- Authentication flow tests
- Message sending/receiving

### Frontend Tests
- Component rendering tests
- User interaction tests
- Navigation tests

## Deployment Checklist

- [ ] Update SECRET_KEY in production
- [ ] Set DEBUG = False
- [ ] Configure ALLOWED_HOSTS
- [ ] Set up HTTPS/SSL certificates
- [ ] Configure PostgreSQL for production
- [ ] Set up Redis for production
- [ ] Configure email backend
- [ ] Set up automated backups
- [ ] Configure logging and monitoring
- [ ] Test all API endpoints
- [ ] Load test the system
- [ ] Set up CI/CD pipeline
