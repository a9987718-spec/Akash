# Contributing Guide

## Getting Started

1. **Fork & Clone**
   ```bash
   git clone https://github.com/your-username/ChatApp.git
   cd ChatApp
   ```

2. **Setup Development Environment**
   - Follow instructions in QUICKSTART.md
   - Or run: `./setup.sh` (macOS/Linux) or `setup.bat` (Windows)

3. **Create Feature Branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

## Code Style

### Python (Backend)
- Follow PEP 8 style guide
- Use 4 spaces for indentation
- Use type hints where appropriate
- Document functions with docstrings

```python
def get_user_messages(user_id: int, limit: int = 50) -> list:
    """
    Get recent messages for a user.
    
    Args:
        user_id: The user's ID
        limit: Maximum number of messages to return
        
    Returns:
        List of message objects
    """
```

### JavaScript/React (Frontend)
- Use arrow functions
- Use const/let (avoid var)
- Use meaningful variable names
- Add PropTypes for components

```javascript
const ChatMessage = ({ message, isOwn }) => (
  <View style={isOwn ? styles.ownMessage : styles.otherMessage}>
    <Text>{message.content}</Text>
  </View>
);

ChatMessage.propTypes = {
  message: PropTypes.object.isRequired,
  isOwn: PropTypes.bool.isRequired,
};
```

## Commit Messages

Use clear, descriptive commit messages:

```
feat: Add message search functionality
fix: Resolve WebSocket connection timeout
docs: Update API documentation
refactor: Simplify message serializer
test: Add tests for authentication
```

## Pull Request Process

1. **Update Documentation**
   - Update README.md if needed
   - Add/update docstrings
   - Update ARCHITECTURE.md for major changes

2. **Add Tests**
   - Add unit tests for new features
   - Add integration tests if applicable
   - Ensure all tests pass

3. **Code Review Checklist**
   - [ ] Code follows style guide
   - [ ] Tests are added/updated
   - [ ] Documentation is updated
   - [ ] No breaking changes (or clearly documented)
   - [ ] Commit messages are clear

4. **Submit PR**
   - Provide clear description
   - Link related issues
   - Include screenshots for UI changes

## Areas to Contribute

### High Priority
- [ ] Typing indicators
- [ ] User presence status
- [ ] Push notifications
- [ ] Message encryption
- [ ] Unit test coverage

### Medium Priority
- [ ] Message reactions/emojis
- [ ] Message edit/delete
- [ ] User blocking
- [ ] Group chats
- [ ] Performance optimizations

### Low Priority
- [ ] UI/UX improvements
- [ ] Documentation
- [ ] Error handling
- [ ] Logging improvements

## Bug Reports

1. **Search Existing Issues**
   - Check if bug is already reported

2. **Provide Details**
   - Steps to reproduce
   - Expected behavior
   - Actual behavior
   - Environment (OS, versions)
   - Error logs/screenshots

## Feature Requests

1. **Describe the Feature**
   - What problem does it solve?
   - How would it work?
   - Any alternatives?

2. **Provide Examples**
   - Screenshots/mockups
   - Use cases
   - Related features

## Development Tools

### Recommended IDEs
- VS Code (Frontend)
- PyCharm (Backend)
- Android Studio (Testing APK)

### Essential Extensions (VS Code)
- Prettier (Code formatter)
- ESLint (JavaScript linter)
- Python (Pylance)
- REST Client (API testing)

### Command Line Tools
- Git
- Docker (optional)
- Postman (API testing)

## Testing

### Run Tests

**Backend:**
```bash
cd backend
python manage.py test
```

**Frontend:**
```bash
cd frontend
npm test
```

### Coverage

**Backend:**
```bash
coverage run --source='.' manage.py test
coverage report
```

## Documentation Standards

### Backend Docstrings
```python
def method_name(param1: Type, param2: Type) -> ReturnType:
    """
    Brief description of what the method does.
    
    Longer description if needed, explaining the logic
    or important details.
    
    Args:
        param1: Description of param1
        param2: Description of param2
        
    Returns:
        Description of return value
        
    Raises:
        ValueError: When validation fails
        
    Example:
        >>> result = method_name("test", 123)
        >>> print(result)
    """
```

### API Documentation
```python
"""
GET /api/endpoint/

Get description of what this does.

Query Parameters:
    - limit: Maximum items to return (default: 50)
    - offset: Skip this many items (default: 0)

Response (200 OK):
    {
        "id": 1,
        "name": "Example"
    }

Response (401 Unauthorized):
    {
        "message": "Not authenticated"
    }
"""
```

## Questions?

- Check existing documentation
- Search Github issues
- Create a new discussion
- Contact maintainers

Thank you for contributing! 🙌
