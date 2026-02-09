# Finance App - Backend API

Backend API for Finance Management App built with Express.js, Node.js, and MongoDB.

## Features

- ✅ User Authentication (JWT-based)
- ✅ Role-based Access Control (Admin/Customer)
- ✅ Loan Management
- ✅ Payment Processing
- ✅ Payment Details Management
- ✅ RESTful API Design
- ✅ MongoDB Database
- ✅ Error Handling
- ✅ Input Validation

## Technology Stack

- **Runtime**: Node.js
- **Framework**: Express.js
- **Database**: MongoDB (Mongoose ODM)
- **Authentication**: JWT (JSON Web Tokens)
- **Password Hashing**: bcryptjs
- **Environment Variables**: dotenv

## Project Structure

```
backend/
├── config/
│   ├── database.js          # MongoDB connection
│   └── jwt.js               # JWT configuration
├── controllers/
│   ├── auth.controller.js   # Authentication logic
│   ├── user.controller.js   # User management
│   ├── loan.controller.js   # Loan operations
│   ├── payment.controller.js # Payment operations
│   └── paymentDetails.controller.js # Payment details
├── middleware/
│   ├── auth.middleware.js   # JWT authentication
│   └── error.middleware.js  # Error handling
├── models/
│   ├── User.js              # User schema
│   ├── Loan.js              # Loan schema
│   └── PaymentDetails.js    # Payment details schema
├── routes/
│   ├── auth.routes.js       # Auth endpoints
│   ├── user.routes.js       # User endpoints
│   ├── loan.routes.js       # Loan endpoints
│   ├── payment.routes.js    # Payment endpoints
│   └── paymentDetails.routes.js # Payment details endpoints
├── utils/
│   └── validators.js        # Validation utilities
├── .env                     # Environment variables (create this)
├── .env.example             # Environment variables template
├── .gitignore               # Git ignore file
├── package.json             # Dependencies
├── server.js                # Main server file
└── README.md                # This file
```

## Prerequisites

- Node.js (v14 or higher)
- MongoDB (local or MongoDB Atlas)
- npm or yarn

## Installation

1. **Clone the repository** (if not already done)
   ```bash
   cd backend
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Create `.env` file**
   ```bash
   cp .env.example .env
   ```
   
   Or manually create `.env` file with:
   ```env
   PORT=3000
   NODE_ENV=development
   MONGODB_URI=mongodb://localhost:27017/finance_app
   JWT_SECRET=your_super_secret_jwt_key_change_this_in_production
   JWT_EXPIRE=7d
   CORS_ORIGIN=http://localhost:3000
   ```

4. **Start MongoDB**
   - Local MongoDB: Make sure MongoDB is running on your system
   - MongoDB Atlas: Update `MONGODB_URI` in `.env` with your connection string

5. **Run the server**
   ```bash
   # Development mode (with nodemon)
   npm run dev
   
   # Production mode
   npm start
   ```

6. **Verify server is running**
   - Open browser: `http://localhost:3000`
   - Check health: `http://localhost:3000/api/health`

## API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `GET /api/auth/me` - Get current user (Protected)

### Users
- `GET /api/users` - Get all users (Admin only)
- `GET /api/users/:id` - Get user by ID (Protected)

### Loans
- `POST /api/loans` - Create new loan (Admin only)
- `GET /api/loans` - Get all loans (Protected)
- `GET /api/loans/:id` - Get loan by ID (Protected)
- `GET /api/loans/customer/:customerId` - Get customer loans (Protected)

### Payments
- `POST /api/payments` - Make payment (Protected)
- `PUT /api/payments/:id/verify` - Verify payment (Admin only)

### Payment Details
- `GET /api/payment-details` - Get payment details (Protected)
- `PUT /api/payment-details` - Update payment details (Admin only)

## API Usage Examples

### Register User
```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "email": "john@example.com",
    "password": "password123",
    "mobile": "1234567890",
    "role": "customer"
  }'
```

### Login
```bash
curl -X POST http://localhost:3000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "username": "john@example.com",
    "password": "password123"
  }'
```

### Create Loan (Admin)
```bash
curl -X POST http://localhost:3000/api/loans \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{
    "customerId": "CUST000001",
    "customerName": "John Doe",
    "customerMobile": "1234567890",
    "principalAmount": 10000,
    "interestRate": 12,
    "totalDays": 30,
    "paymentFrequency": "daily"
  }'
```

### Make Payment
```bash
curl -X POST http://localhost:3000/api/payments \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{
    "loanId": "LOAN_ID",
    "amount": 500,
    "paymentMethod": "upi",
    "transactionId": "TXN123456"
  }'
```

## Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `PORT` | Server port | 3000 |
| `NODE_ENV` | Environment (development/production) | development |
| `MONGODB_URI` | MongoDB connection string | mongodb://localhost:27017/finance_app |
| `JWT_SECRET` | Secret key for JWT tokens | (required) |
| `JWT_EXPIRE` | JWT token expiration | 7d |
| `CORS_ORIGIN` | Allowed CORS origin | http://localhost:3000 |

## Database Models

### User
- name, email, password, mobile, role, customerId, createdAt, updatedAt

### Loan
- customerId, customerName, customerMobile, principalAmount, interestRate, totalDays, paymentFrequency, dailyAmount, totalAmount, paidAmount, remainingAmount, daysPaid, daysRemaining, startDate, expectedEndDate, status, payments[], createdAt, updatedAt

### PaymentDetails
- qrCodeUrl, upiId, bankName, accountNumber, ifscCode, accountHolderName, createdAt, updatedAt

## Authentication

All protected routes require a JWT token in the Authorization header:
```
Authorization: Bearer YOUR_JWT_TOKEN
```

## Error Handling

The API returns consistent error responses:
```json
{
  "success": false,
  "message": "Error message here"
}
```

## Development

### Scripts
- `npm start` - Start server in production mode
- `npm run dev` - Start server in development mode with nodemon

### Adding New Features
1. Create model in `models/`
2. Create controller in `controllers/`
3. Create routes in `routes/`
4. Add route to `server.js`

## Troubleshooting

### MongoDB Connection Issues
- Ensure MongoDB is running
- Check `MONGODB_URI` in `.env`
- For MongoDB Atlas, ensure IP whitelist includes your IP

### Port Already in Use
- Change `PORT` in `.env`
- Or kill the process using port 3000

### JWT Token Issues
- Ensure `JWT_SECRET` is set in `.env`
- Check token expiration
- Verify token format: `Bearer TOKEN`

## Security Notes

- Change `JWT_SECRET` in production
- Use strong passwords
- Enable HTTPS in production
- Validate all inputs
- Use environment variables for sensitive data

## License

ISC

## Support

For issues or questions, please check the frontend documentation or create an issue.

