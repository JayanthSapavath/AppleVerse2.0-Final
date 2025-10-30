# How to Start Backend Server

## Quick Start

1. **Open Terminal**

2. **Navigate to backend folder:**
   ```bash
   cd /Users/jayanthsapavath/Documents/AppleVerse2.0-Final/backend
   ```

3. **Start the server:**
   ```bash
   npm start
   ```

4. **You should see:**
   ```
   🚀 Server running on http://localhost:5001
   ✅ Connected to MongoDB (appleverse)
   ✅ Collected 912 records and 556 images
   ```

5. **Then refresh your browser at:** `http://localhost:3000/library`

## If you see errors:

- **Port already in use:** Kill the process: `lsof -ti:5001 | xargs kill -9`
- **Module not found:** Run `npm install` in the backend folder
- **MongoDB error:** MongoDB must be running locally

## Verify it's working:

Open another terminal and run:
```bash
curl http://localhost:5001/api/varieties | head -c 100
```

You should see JSON data starting with `[{"ACNO":...`

