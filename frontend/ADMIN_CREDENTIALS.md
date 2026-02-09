# Admin Login Credentials

## Default Admin Account

**Username:** `Admin`  
**Password:** `Admin@123`

---

## How to Login as Admin

1. Open the app
2. Click on Login
3. Enter:
   - **Username:** Admin
   - **Password:** Admin@123
4. Click Login

You will be logged in as Administrator with full admin access.

---

## Admin Features

Once logged in as admin, you can:

### 1. Add Customers
- Click the "Add Customer" floating button
- Fill in customer details:
  - Customer ID (unique)
  - Customer Name
  - Mobile Number
- Set login credentials:
  - Username (for customer login)
  - Password (for customer login)
- Add loan details:
  - Principal Amount
  - Interest Rate
  - Total Days
  - Payment Frequency

### 2. View All Loans
- See all customer loans
- Search by name, ID, or mobile
- View statistics (total, active, completed)

### 3. Track Payments
- View payment history
- Monitor customer payments
- Check overdue loans

### 4. Update Payment Methods
- Click payment icon in app bar
- Update QR code
- Update UPI ID
- Update bank details

---

## Creating Customer Accounts

### Step 1: Click "Add Customer"
Located at the bottom right of the admin dashboard.

### Step 2: Enter Customer Information
```
Customer ID: CUST001
Customer Name: John Doe
Mobile Number: 9876543210
```

### Step 3: Create Login Credentials
```
Username: john123
Password: John@123
```
⚠️ **Important:** Share these credentials with the customer!

### Step 4: Add Loan Details
```
Principal Amount: 50000
Interest Rate: 10
Total Days: 100
Payment Frequency: Daily
```

### Step 5: Submit
Click "Create Customer & Loan" button.

### Step 6: Save Credentials
A dialog will show the customer's login credentials.  
**Copy and share these with the customer.**

---

## Customer Login Process

After you create a customer account:

1. **Share credentials** with the customer
2. Customer opens the app
3. Customer enters:
   - Username: (the one you created)
   - Password: (the one you created)
4. Customer clicks Login
5. Customer can now:
   - View their loan
   - Make payments
   - Track milestones

---

## Security Notes

### Admin Password
- The admin password `Admin@123` is hardcoded in the app
- This is for initial setup
- In production, change this in the backend

### Customer Passwords
- Create strong passwords for customers
- Use combination of letters, numbers, symbols
- Minimum 6 characters
- Examples:
  - `Customer@123`
  - `John@2024`
  - `SecurePass1`

### Best Practices
- ✅ Create unique customer IDs
- ✅ Use strong passwords
- ✅ Keep customer credentials secure
- ✅ Share credentials safely (in person, secure message)
- ❌ Don't share admin credentials
- ❌ Don't reuse passwords

---

## Example Customer Accounts

You can create test accounts like:

### Customer 1
```
Customer ID: CUST001
Name: Rajesh Kumar
Mobile: 9876543210
Username: rajesh123
Password: Rajesh@123

Loan: ₹50,000 @ 10% for 100 days
```

### Customer 2
```
Customer ID: CUST002
Name: Priya Sharma
Mobile: 9876543211
Username: priya456
Password: Priya@456

Loan: ₹30,000 @ 8% for 60 days
```

### Customer 3
```
Customer ID: CUST003
Name: Amit Patel
Mobile: 9876543212
Username: amit789
Password: Amit@789

Loan: ₹100,000 @ 12% for 180 days
```

---

## Troubleshooting

### Cannot Login as Admin
- Check username is exactly: **Admin** (capital A)
- Check password is exactly: **Admin@123**
- No extra spaces

### Customer Cannot Login
- Verify you shared correct username/password
- Check there are no typos
- Ensure customer account was created successfully

### Forgot Customer Credentials
- Admin needs to view customer details in backend
- Or create a new account for the customer

---

## Quick Reference

| Role | Username | Password |
|------|----------|----------|
| Admin | `Admin` | `Admin@123` |
| Customer | Created by admin | Set by admin |

---

**Last Updated:** January 2026  
**App Version:** 1.0.0

