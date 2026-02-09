# Quick Start Guide

Get your backend up and running in 5 minutes!

## Step 1: Install Dependencies

```bash
cd backend
npm install
```

## Step 2: Create .env File

Create a `.env` file in the `backend` directory with this content:

```env
PORT=3000
NODE_ENV=development
MONGODB_URI=mongodb://localhost:27017/finance_app
JWT_SECRET=finance_app_jwt_secret_key_2024_change_in_production
JWT_EXPIRE=7d
CORS_ORIGIN=http://localhost:3000
```

**Note**: Make sure MongoDB is running on your system, or update `MONGODB_URI` with your MongoDB Atlas connection string.

## Step 3: Start MongoDB

### Local MongoDB:
```bash
# Windows
net start MongoDB

# Mac/Linux
mongod
```

### Or use MongoDB Atlas (Cloud):
- Sign up at https://www.mongodb.com/cloud/atlas
- Create a free cluster
- Get connection string
- Update `MONGODB_URI` in `.env`

## Step 4: Start the Server

```bash
# Development mode (auto-restart on changes)
npm run dev

# Production mode
npm start
```

## Step 5: Verify It's Working

Open your browser and visit:
- http://localhost:3000 - Should show API info
- http://localhost:3000/api/health - Should show health status

## Test the API

### Register a User
```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Admin User",
    "email": "admin@test.com",
    "password": "admin123",
    "mobile": "1234567890",
    "role": "admin"
  }'
```

### Login
```bash
curl -X POST http://localhost:3000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "username": "admin@test.com",
    "password": "admin123"
  }'
```

Copy the `token` from the response and use it in subsequent requests.

## Troubleshooting

### Port Already in Use
- Change `PORT` in `.env` to a different port (e.g., 3001)

### MongoDB Connection Error
- Make sure MongoDB is running
- Check `MONGODB_URI` in `.env`
- For MongoDB Atlas, check your IP whitelist

### Module Not Found
- Run `npm install` again
- Delete `node_modules` and `package-lock.json`, then run `npm install`

## Next Steps

1. Update frontend API URL in `frontend/lib/constants/app_constants.dart`
2. Test all endpoints
3. Create test users (admin and customer)
4. Start developing!

For more details, see [README.md](./README.md)

