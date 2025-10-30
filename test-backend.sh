#!/bin/bash
echo "Testing Backend Connection..."
echo ""

# Test port 5001
echo "1. Testing http://localhost:5001/api/varieties..."
STATUS=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:5001/api/varieties 2>/dev/null)
if [ "$STATUS" = "200" ]; then
    echo "   ✅ SUCCESS - Backend responding on port 5001"
    RECORDS=$(curl -s http://localhost:5001/api/varieties | python3 -c "import sys, json; print(len(json.load(sys.stdin)))" 2>/dev/null)
    echo "   📊 Records returned: $RECORDS"
else
    echo "   ❌ FAILED - Status code: $STATUS"
    echo "   Backend is not responding on port 5001"
fi

echo ""
echo "2. Checking if backend process is running..."
if ps -p 5869 > /dev/null 2>&1; then
    echo "   ✅ Backend process running (PID 5869)"
    echo "   But it might be on wrong port or crashed"
else
    echo "   ❌ Backend process not found"
fi

echo ""
echo "💡 SOLUTION: Restart backend server"
