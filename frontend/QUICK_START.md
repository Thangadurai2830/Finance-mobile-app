# Finance App - Quick Start Guide

## 🚀 Get Started in 5 Minutes

### Prerequisites Check
```bash
flutter --version  # Should be 3.10.1+
dart --version     # Should be included
```

---

## 📦 Installation

### Step 1: Install Dependencies
```bash
cd frontend
flutter pub get
```

### Step 2: Update Backend URL
Open `lib/constants/app_constants.dart` and update:
```dart
static const String baseUrl = 'http://localhost:3000/api';
// Change to your backend URL
```

### Step 3: Add Logo (Optional)
Place your logo at: `assets/images/logo.png`
(Or use the automatic placeholder)

### Step 4: Run the App
```bash
flutter run
```

---

## 🎯 Quick Navigation Guide

### For Admins
```
1. Login as Admin
2. View Dashboard (statistics, all loans)
3. Click "Add Loan" button → Create new loan
4. Click any loan card → View details
5. Click payment icon → Update QR/UPI/Bank details
```

### For Customers
```
1. Login as Customer
2. View Dashboard (active loan summary)
3. Click "Make Payment" → Choose method → Pay
4. Click "Milestones" → See all payment days
5. Pull down → Refresh loan data
```

---

## 🔑 Default Test Users

### After Backend Setup
Create these test accounts:

**Admin Account:**
```
Email: admin@test.com
Password: admin123
Role: admin
```

**Customer Account:**
```
Email: customer@test.com
Password: customer123
Role: customer
```

---

## 📱 App Structure at a Glance

```
Finance App
├── 🔐 Authentication
│   ├── Login
│   └── Register
│
├── 👨‍💼 Admin Module
│   ├── Dashboard (stats, all loans)
│   ├── Add Loan (create new)
│   ├── Loan Details (view/track)
│   └── Payment Settings (QR/UPI/Bank)
│
└── 👤 Customer Module
    ├── Dashboard (active loan)
    ├── Make Payment (pay now)
    └── Milestones (track progress)
```

---

## 🎨 Key Features Summary

| Feature | Admin | Customer |
|---------|-------|----------|
| View All Loans | ✅ | ❌ |
| Create Loan | ✅ | ❌ |
| Update Payment Info | ✅ | ❌ |
| Make Payment | ❌ | ✅ |
| View Milestones | ❌ | ✅ |
| Search Customers | ✅ | ❌ |
| Track Progress | ✅ | ✅ |

---

## 💳 Payment Methods

### 1. UPI Payment
- View UPI ID
- Copy to clipboard
- Make payment externally
- Enter transaction ID

### 2. QR Code
- View full-size QR code
- Scan with payment app
- Automatic amount display

### 3. Bank Transfer
- View complete bank details
- Transfer manually
- Enter transaction ID

---

## 🎯 Milestone Colors

| Color | Status | Meaning |
|-------|--------|---------|
| 🟢 Green | Paid | Payment completed |
| 🟡 Yellow | Today | Pay now (24h window) |
| 🔴 Red | Overdue | Past due, unpaid |
| ⚪ Grey | Locked | Future, not available |

---

## ⚡ Quick Commands

### Run on Different Platforms
```bash
# Web
flutter run -d chrome

# Windows
flutter run -d windows

# Android (with device)
flutter run -d <device-id>

# List devices
flutter devices
```

### Build for Production
```bash
# Android APK
flutter build apk --release

# Windows
flutter build windows --release

# Web
flutter build web --release
```

### Debug & Test
```bash
# Run tests
flutter test

# Check for issues
flutter doctor

# Clean build
flutter clean && flutter pub get
```

---

## 🔧 Common Issues & Fixes

### Issue: Dependencies Error
```bash
flutter clean
flutter pub get
flutter pub upgrade
```

### Issue: Build Error
```bash
flutter clean
rm -rf build/
flutter pub get
flutter run
```

### Issue: API Connection Failed
1. Check backend is running
2. Verify URL in `app_constants.dart`
3. Check network connection
4. Test API with Postman

---

## 📊 Loan Calculation Logic

### Interest Formula
```
Interest = (Principal × Rate × Days) / (365 × 100)
Total = Principal + Interest
Daily Amount = Total / Days
```

### Example
```
Principal: ₹50,000
Interest Rate: 10% per year
Duration: 100 days

Interest = (50000 × 10 × 100) / 36500 = ₹1,369.86
Total = 50000 + 1369.86 = ₹51,369.86
Daily = 51369.86 / 100 = ₹513.70
```

---

## 📂 Important Files

| File | Purpose |
|------|---------|
| `lib/main.dart` | App entry point |
| `lib/constants/app_constants.dart` | All configurations |
| `lib/services/auth_service.dart` | Login/logout logic |
| `lib/services/loan_service.dart` | Loan operations |
| `pubspec.yaml` | Dependencies |

---

## 🎨 Customization Quick Tips

### Change App Name
```yaml
# pubspec.yaml
name: your_app_name
```

### Change Colors
```dart
// lib/constants/app_constants.dart
static const Color primaryColor = Color(0xFF2196F3);
```

### Change Logo
Replace: `assets/images/logo.png`

---

## 📞 API Endpoints Reference

### Authentication
```
POST /api/auth/register
POST /api/auth/login
```

### Loans
```
GET  /api/loans                         # All loans (admin)
GET  /api/loans/customer/:customerId    # Customer loans
GET  /api/loans/:loanId                 # Loan details
POST /api/loans                         # Create loan (admin)
```

### Payments
```
POST /api/payments                      # Make payment
PUT  /api/payments/:paymentId/verify    # Verify (admin)
```

### Payment Details
```
GET /api/payment-details                # Get details
PUT /api/payment-details                # Update (admin)
```

---

## ✅ Pre-Launch Checklist

- [ ] Backend API running
- [ ] Database configured
- [ ] API URL updated in app
- [ ] Test user accounts created
- [ ] Logo added (optional)
- [ ] Firebase configured (optional)
- [ ] App tested on target devices
- [ ] All features working
- [ ] Error handling tested

---

## 🎉 You're Ready!

### Next Steps:
1. ✅ Frontend is complete
2. ⏳ Set up backend (Express + MongoDB)
3. ⏳ Connect and test
4. ⏳ Deploy and launch

### Need Help?
- 📘 Read `SETUP_GUIDE.md` for detailed setup
- 📗 Check `FEATURES.md` for all features
- 📕 Review `IMPLEMENTATION_SUMMARY.md` for technical details

---

## 🚀 Launch Command

```bash
cd frontend
flutter pub get
flutter run
```

**That's it! Your Finance App is ready to run!** 🎊

---

**Quick Start Guide v1.0**
**Last Updated**: January 2026

