# Environment Variables Setup

Create a `.env` file in the `backend` directory with the following content:

```env
# Server Configuration
PORT=3000
NODE_ENV=development

# MongoDB Configuration
# For local MongoDB:
MONGODB_URI=mongodb://localhost:27017/finance_app

# For MongoDB Atlas (Cloud):
# MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/finance_app?retryWrites=true&w=majority

# JWT Configuration
JWT_SECRET=finance_app_jwt_secret_key_2024_change_in_production
JWT_EXPIRE=7d

# CORS Configuration
CORS_ORIGIN=http://localhost:3000
```

## Important Notes

1. **Never commit `.env` file to version control** - It's already in `.gitignore`
2. **Change JWT_SECRET in production** - Use a strong, random secret key
3. **Update MONGODB_URI** - Use your actual MongoDB connection string
4. **Update CORS_ORIGIN** - Set to your frontend URL in production

## Quick Setup

1. Copy the content above
2. Create a new file named `.env` in the `backend` folder
3. Paste the content
4. Update the values as needed

