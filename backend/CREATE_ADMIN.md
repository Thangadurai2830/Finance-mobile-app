# Create Admin User

This guide will help you create an admin user with the following credentials:
- **Username**: Admin
- **Password**: Admin@123

## Method 1: Using the Script (Recommended)

1. Make sure your backend server is **NOT running** (or it's okay if it is, the script connects separately)

2. Make sure MongoDB is running and your `.env` file is configured correctly

3. Run the create-admin script:
   ```bash
   cd backend
   npm run create-admin
   ```

   Or directly:
   ```bash
   node create-admin.js
   ```

4. The script will:
   - Connect to your MongoDB database
   - Check if an admin user already exists
   - Create the admin user if it doesn't exist
   - Display the login credentials

## Method 2: Using the API

If your backend server is running, you can use the registration API:

### Using curl:
```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Admin",
    "email": "admin@financeapp.com",
    "password": "Admin@123",
    "mobile": "1234567890",
    "role": "admin"
  }'
```

### Using Postman or any HTTP client:
- **URL**: `POST http://localhost:3000/api/auth/register`
- **Headers**: `Content-Type: application/json`
- **Body**:
```json
{
  "name": "Admin",
  "email": "admin@financeapp.com",
  "password": "Admin@123",
  "mobile": "1234567890",
  "role": "admin"
}
```

## Login Credentials

After creating the admin user, you can login with:

**Option 1 - Using Username:**
- Username: `Admin`
- Password: `Admin@123`

**Option 2 - Using Email:**
- Email: `admin@financeapp.com`
- Password: `Admin@123`

## Notes

- The admin user will have full access to all admin functions
- The password will be automatically hashed before saving to the database
- If an admin user already exists, the script will inform you and exit
- You can change the email in the script if needed (must be a valid email format)

## Troubleshooting

### Error: "User already exists"
- An admin user with this email or name already exists
- You can either:
  - Use the existing admin credentials
  - Delete the existing user from the database
  - Change the email/name in the script

### Error: "MongoDB connection failed"
- Make sure MongoDB is running
- Check your `.env` file has the correct `MONGODB_URI`
- For MongoDB Atlas, ensure your IP is whitelisted

### Error: "Validation failed"
- Make sure the email is in valid format (e.g., `admin@financeapp.com`)
- Mobile number must be exactly 10 digits
- Password must be at least 6 characters

