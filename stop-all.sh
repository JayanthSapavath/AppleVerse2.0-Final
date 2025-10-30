#!/bin/bash

echo "🛑 Stopping all processes..."

# Stop backend (port 5000)
lsof -ti:5000 | xargs kill -9 2>/dev/null

# Stop frontend (port 3000)  
lsof -ti:3000 | xargs kill -9 2>/dev/null

# Stop all Node processes (if needed)
pkill -9 node 2>/dev/null

sleep 2

# Verify
if lsof -ti:5000 > /dev/null 2>&1; then
  echo "⚠️  Port 5000 still in use"
else
  echo "✅ Port 5000 is free"
fi

if lsof -ti:3000 > /dev/null 2>&1; then
  echo "⚠️  Port 3000 still in use"
else
  echo "✅ Port 3000 is free"
fi

echo "✅ All processes stopped!"

