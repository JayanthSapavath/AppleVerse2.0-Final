#!/bin/bash
echo "🔄 Restarting Backend Server..."

# Kill old processes on port 5000
echo "1. Stopping old backend processes..."
lsof -ti:5000 | xargs kill -9 2>/dev/null
sleep 2

# Check if port is free
if lsof -ti:5000 > /dev/null 2>&1; then
  echo "   ⚠️  Port 5000 still in use - may be AirTunes"
  echo "   💡 Try using port 5001 instead"
else
  echo "   ✅ Port 5000 is now free"
fi

# Start backend
echo ""
echo "2. Starting backend server..."
cd "$(dirname "$0")/backend"
npm start

