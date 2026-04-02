#!/bin/bash

echo "🚀 ChatApp Setup Script"
echo "======================"

# Backend Setup
echo ""
echo "📦 Setting up Backend..."
cd backend

# Check if Python is available
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 is required but not installed."
    exit 1
fi

# Create virtual environment
python3 -m venv venv
source venv/bin/activate

# Install Python dependencies
pip install -r requirements.txt

# Database migrations
echo "🗄️  Running database migrations..."
python manage.py migrate

# Create superuser (optional)
read -p "Create a superuser? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    python manage.py createsuperuser
fi

# Create test users
read -p "Create test users? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    python manage.py create_test_users
fi

cd ..

# Frontend Setup
echo ""
echo "📱 Setting up Frontend..."
cd frontend

# Check if Node.js is available
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is required but not installed."
    exit 1
fi

# Install Node dependencies
npm install

# Copy environment file
if [ ! -f .env ]; then
    cp .env.example .env
    echo "✅ Created .env file. Please update with your settings."
fi

cd ..

echo ""
echo "✅ Setup complete!"
echo ""
echo "📝 Next steps:"
echo "1. Update backend/.env with your database credentials"
echo "2. Run: source backend/venv/bin/activate && daphne -b 0.0.0.0 -p 8000 chatproject.asgi:application"
echo "3. In another terminal, run: cd frontend && npm start"
echo ""
echo "For detailed instructions, see QUICKSTART.md"
