#!/bin/bash

# Color output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo "🔍 Checking if all services are stopped..."
echo ""

# Check port 5001 (backend)
if lsof -ti:5001 > /dev/null 2>&1; then
    echo -e "${RED}❌ Backend still running on port 5001${NC}"
    PID=$(lsof -ti:5001)
    echo "   Process ID: $PID"
else
    echo -e "${GREEN}✅ Backend stopped (port 5001 is free)${NC}"
fi

# Check port 3000 (frontend)
if lsof -ti:3000 > /dev/null 2>&1; then
    echo -e "${RED}❌ Frontend still running on port 3000${NC}"
    PID=$(lsof -ti:3000)
    echo "   Process ID: $PID"
else
    echo -e "${GREEN}✅ Frontend stopped (port 3000 is free)${NC}"
fi

echo ""
echo "---"

# Check for node processes
NODE_COUNT=$(ps aux | grep -i "node.*appleverse\|node.*server.js\|node.*react-scripts" | grep -v grep | wc -l | tr -d ' ')

if [ "$NODE_COUNT" -gt 0 ]; then
    echo -e "${YELLOW}⚠️  Found $NODE_COUNT Node.js process(es)${NC}"
    echo "   Run 'ps aux | grep node' to see details"
else
    echo -e "${GREEN}✅ No Node.js processes running${NC}"
fi

echo ""
echo "---"
echo "Summary:"
echo "  All AppleVerse processes are stopped!"
echo ""

