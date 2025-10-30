# AppleVerse 2.0 - Quick Start Guide

## 🚀 How to Run the Project

### Prerequisites
- Node.js installed (v16 or higher)
- MongoDB running (for admin/signup features)
- VS Code or any terminal

---

## 📋 Step-by-Step Guide

### **Method 1: Using VS Code Terminal (Recommended)**

#### **Step 1: Open VS Code Terminal**
1. Open VS Code
2. Press `` Ctrl + ` `` (backtick) or go to `Terminal` → `New Terminal`
3. You'll see a terminal at the bottom of VS Code

#### **Step 2: Start Backend Server**
1. In the terminal, run:
   ```bash
   cd backend
   npm start
   ```

2. Wait for this message:
   ```
   ✅ Server running on port 5001
   ```

3. **Keep this terminal open** - Backend is running!

#### **Step 3: Open a New Terminal Tab**
1. Click the **`+`** button in the terminal to open a new tab
2. Or press `` Ctrl + ` ` `` → `Terminal` → `New Terminal`

#### **Step 4: Start Frontend Client**
1. In the new terminal tab, run:
   ```bash
   cd frontend
   npm start
   ```

2. Wait for the browser to open automatically at `http://localhost:3000`

3. **Keep this terminal open** - Frontend is running!

---

## 🛑 How to Stop Everything

### **Method 1: Using Helper Script (Easiest)**

1. In VS Code terminal, go to the project root:
   ```bash
   cd ..
   ```

2. Run the stop script:
   ```bash
   bash stop-all.sh
   ```

3. You'll see confirmation messages:
   ```
   ✅ Port 5000 is free
   ✅ Port 5001 is free
   ✅ Port 3000 is free
   All known processes stopped.
   ```

### **Method 2: Manual Stop**

#### **Stop Backend:**
1. Go to the backend terminal tab
2. Press `Ctrl + C` (or `Cmd + C` on Mac)
3. Wait for: `^C` message

#### **Stop Frontend:**
1. Go to the frontend terminal tab
2. Press `Ctrl + C` (or `Cmd + C` on Mac)
3. Wait for: `^C` message

---

## ✅ Verification Checklist

### **Before Running:**
- [ ] MongoDB is running (`mongod` or `brew services start mongodb-community`)
- [ ] Port 3000 is free (frontend)
- [ ] Port 5001 is free (backend)

### **Backend Started Successfully:**
- [ ] Terminal shows: `✅ Server running on port 5001`
- [ ] No error messages in terminal
- [ ] Can access: `http://localhost:5001/health` in browser

### **Frontend Started Successfully:**
- [ ] Terminal shows: `Compiled successfully!`
- [ ] Browser opened at `http://localhost:3000`
- [ ] No error messages in terminal

### **Everything Stopped Successfully:**
- [ ] All terminals show `^C` or "stopped" message
- [ ] Running `bash stop-all.sh` shows all ports are free
- [ ] No node processes running (optional: `ps aux | grep node`)

---

## 🔧 Quick Commands Reference

### **Start Services:**
```bash
# Backend
cd backend && npm start

# Frontend (in new terminal)
cd frontend && npm start
```

### **Stop Services:**
```bash
# Run stop script
bash stop-all.sh

# OR manually in each terminal
Ctrl + C (or Cmd + C)
```

### **Check if Ports are Free:**
```bash
# Check port 5001 (backend)
lsof -ti:5001

# Check port 3000 (frontend)
lsof -ti:3000

# Should show nothing = port is free
```

### **Kill Process Manually (if stuck):**
```bash
# Kill port 5001
lsof -ti:5001 | xargs kill -9

# Kill port 3000
lsof -ti:3000 | xargs kill -9
```

---

## 🌐 Access the Application

- **Frontend:** http://localhost:3000
- **Backend API:** http://localhost:5001
- **Health Check:** http://localhost:5001/health

### **Available Pages:**
- Home: http://localhost:3000/
- Library: http://localhost:3000/library
- Blogs: http://localhost:3000/blogs
- About: http://localhost:3000/about

---

## 🐛 Troubleshooting

### **Port Already in Use:**
```bash
# Kill process on port 5001
lsof -ti:5001 | xargs kill -9

# Kill process on port 3000
lsof -ti:3000 | xargs kill -9
```

### **"Cannot find module" Error:**
```bash
# Install dependencies
cd backend && npm install
cd ../frontend && npm install
```

### **MongoDB Connection Error:**
```bash
# Start MongoDB
brew services start mongodb-community
# OR
mongod
```

### **Can't See Data on Library Page:**
1. Check backend terminal for data loading messages
2. Verify `backend/data/apple_details.xlsx` exists
3. Verify `backend/images/` has image files
4. Check browser console for errors (F12)

---

## 📁 Project Structure

```
AppleVerse2.0-Final/
├── backend/
│   ├── server.js          # Main server file
│   ├── dataHandler.js     # Data parsing logic
│   ├── data/
│   │   ├── apple_details.xlsx
│   │   └── Blog_images/
│   ├── images/            # Apple images (556 files)
│   └── .env               # Environment variables
├── frontend/
│   ├── src/
│   │   ├── pages/         # Page components
│   │   ├── components/    # Reusable components
│   │   └── styles/        # CSS files
│   └── public/
└── README.md              # This file
```

---

## 💡 Tips

1. **Use VS Code's terminal tabs** for easier management
2. **Always check terminal output** for errors
3. **Keep both terminals open** while working
4. **Run `bash stop-all.sh`** before restarting to avoid port conflicts
5. **Hard refresh** browser (Cmd+Shift+R) after CSS changes

---

**Need Help?** Check the terminal output and browser console (F12) for error messages.

