# CORS Error Fix Guide

## ✅ What Was Fixed

The CORS configuration has been updated to:
1. **Allow ALL origins in development mode** - This fixes the Flutter web localhost port issue
2. **Handle preflight OPTIONS requests** - Explicitly handles CORS preflight
3. **Support all required HTTP methods** - GET, POST, PUT, DELETE, PATCH, OPTIONS

## 🔧 Steps to Fix

### Step 1: Restart Your Backend Server

**IMPORTANT**: You MUST restart the server for changes to take effect!

```bash
# Stop the current server (Press Ctrl+C)
# Then restart:
cd backend
npm run dev
```

You should see:
```
🚀 Server running on port 3000
📝 Environment: development
🌐 API URL: http://localhost:3000/api
✅ MongoDB connected successfully
```

### Step 2: Verify Server is Running

Open a new terminal and test the connection:

```bash
cd backend
node test-connection.js
```

You should see CORS headers in the output.

### Step 3: Check Your .env File

Make sure your `.env` file exists in the `backend` folder:

```env
PORT=3000
NODE_ENV=development
MONGODB_URI=mongodb://localhost:27017/finance_app
JWT_SECRET=finance_app_jwt_secret_key_2024_change_in_production
JWT_EXPIRE=7d
CORS_ORIGIN=http://localhost:3000
```

**Note**: In development, `CORS_ORIGIN` doesn't matter because we allow all origins.

### Step 4: Refresh Your Flutter Web App

1. Stop your Flutter app (if running)
2. Clear browser cache (Ctrl+Shift+Delete or Cmd+Shift+Delete)
3. Restart Flutter web:
   ```bash
   cd frontend
   flutter run -d chrome
   ```

## 🧪 Test the Connection

### Option 1: Using Browser
Open: `http://localhost:3000/api/health`

You should see:
```json
{
  "status": "OK",
  "message": "Finance App API is running",
  "timestamp": "..."
}
```

### Option 2: Using curl
```bash
curl -X GET http://localhost:3000/api/health \
  -H "Origin: http://localhost:63522" \
  -v
```

Look for `Access-Control-Allow-Origin` in the response headers.

### Option 3: Using the test script
```bash
cd backend
node test-connection.js
```

## 🐛 Troubleshooting

### Error: "Cannot connect to server"
- **Solution**: Make sure the backend server is running
- Check: `http://localhost:3000/api/health` in browser

### Error: "MongoDB connection error"
- **Solution**: Start MongoDB or update `MONGODB_URI` in `.env`
- Local MongoDB: `mongod` or `net start MongoDB` (Windows)
- MongoDB Atlas: Update connection string in `.env`

### Error: Still getting CORS errors
1. **Clear browser cache** - Old CORS headers might be cached
2. **Restart both servers** - Backend AND Flutter
3. **Check browser console** - Look for the exact error message
4. **Verify server logs** - Check backend terminal for errors

### Error: "Module not found"
- **Solution**: Install dependencies
  ```bash
  cd backend
  npm install
  ```

## 📝 Current CORS Configuration

- **Development**: Allows ALL origins (any localhost port)
- **Production**: Only allows origins specified in `CORS_ORIGIN` env variable
- **Methods**: GET, POST, PUT, DELETE, PATCH, OPTIONS
- **Headers**: Content-Type, Authorization, X-Requested-With, Accept
- **Credentials**: Enabled

## ✅ Verification Checklist

- [ ] Backend server is running (`npm run dev`)
- [ ] MongoDB is connected (check server logs)
- [ ] `.env` file exists in `backend` folder
- [ ] Server responds to `http://localhost:3000/api/health`
- [ ] Flutter app restarted after backend changes
- [ ] Browser cache cleared

## 🎯 Next Steps

Once CORS is fixed:
1. Test login/register endpoints
2. Test loan creation (admin)
3. Test payment endpoints
4. Verify all API calls work from Flutter app

If you still have issues, check:
- Backend server logs for errors
- Browser console for detailed error messages
- Network tab in browser DevTools

