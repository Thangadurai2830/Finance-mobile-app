# Finance App - Setup Guide

## Overview

This is a comprehensive Finance Management App built with Flutter for frontend, Express.js for backend, and MongoDB + Firebase for data storage.

### Features

#### Admin Features
- View all customers and their loans
- Add new loans with custom terms
- Track payment history
- Update payment details (QR code, UPI, Bank)
- Monitor collection statistics
- Verify customer payments

#### Customer Features
- View active and completed loans
- Make payments (UPI/QR/Bank Transfer)
- Track payment milestones with 24-hour unlock system
- View payment history
- See remaining amount and days
- Pay daily amount, extra amount, or full amount

## Project Structure

```
frontend/lib/
├── constants/
│   └── app_constants.dart          # App-wide constants and configurations
├── models/
│   ├── user_model.dart             # User data model
│   ├── loan_model.dart             # Loan and Payment models
│   └── payment_details_model.dart  # Payment details model
├── services/
│   ├── auth_service.dart           # Authentication service
│   ├── loan_service.dart           # Loan management service
│   └── payment_details_service.dart # Payment details service
├── screens/
│   ├── auth/
│   │   ├── login_screen.dart       # Login screen
│   │   └── register_screen.dart    # Registration screen
│   ├── admin/
│   │   ├── admin_dashboard_screen.dart    # Admin dashboard
│   │   ├── add_loan_screen.dart           # Add new loan
│   │   ├── loan_details_screen.dart       # Loan details view
│   │   └── payment_settings_screen.dart   # Payment settings
│   ├── customer/
│   │   ├── customer_dashboard_screen.dart # Customer dashboard
│   │   ├── loan_payment_screen.dart       # Make payment
│   │   └── milestones_screen.dart         # Payment milestones
│   └── splash_screen.dart          # Splash screen
├── assets/
│   └── images/
│       └── logo.png                # App logo
└── main.dart                       # App entry point
```

## Setup Instructions

### Prerequisites

1. **Flutter SDK** (version 3.10.1 or higher)
   ```bash
   flutter --version
   ```

2. **Dart SDK** (comes with Flutter)

3. **Android Studio** / **VS Code** with Flutter extensions

4. **Backend API** running (Express.js + MongoDB)

### Installation Steps

1. **Navigate to the frontend directory:**
   ```bash
   cd frontend
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Update API URL:**
   - Open `lib/constants/app_constants.dart`
   - Update `baseUrl` with your backend API URL:
     ```dart
     static const String baseUrl = 'http://your-api-url:3000/api';
     ```

4. **Setup Firebase (Optional):**
   - Create a Firebase project
   - Add your Android/iOS apps to Firebase
   - Download `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
   - Place them in the appropriate directories
   - Uncomment Firebase initialization in `main.dart`:
     ```dart
     await Firebase.initializeApp();
     ```

5. **Add your app logo:**
   - Place your logo image at `assets/images/logo.png`
   - Or use the placeholder logo that appears automatically

6. **Run the app:**
   ```bash
   flutter run
   ```

## Key Concepts

### Payment Frequency
- **Daily**: Customer pays every day
- **Weekly**: Customer pays every 7 days
- **Monthly**: Customer pays every 30 days
- **Yearly**: Customer pays every 365 days

### Milestone System
Each day has a 24-hour unlock period:
- **Locked** (Grey): Future days not yet available
- **Unlocked** (Yellow): Today - available for payment
- **Overdue** (Red): Past due days not yet paid
- **Paid** (Green): Successfully paid days

### Payment Methods
1. **UPI**: Pay using UPI ID
2. **QR Code**: Scan QR code to pay
3. **Bank Transfer**: Direct bank account transfer

### User Roles
1. **Admin**: Full access to manage loans and customers
2. **Customer**: View own loans and make payments

## API Integration

### Authentication Endpoints
- POST `/api/auth/login` - User login
- POST `/api/auth/register` - User registration

### Loan Endpoints
- GET `/api/loans` - Get all loans (Admin)
- GET `/api/loans/customer/:customerId` - Get customer loans
- GET `/api/loans/:loanId` - Get loan details
- POST `/api/loans` - Create new loan (Admin)

### Payment Endpoints
- POST `/api/payments` - Record payment
- PUT `/api/payments/:paymentId/verify` - Verify payment (Admin)

### Payment Details Endpoints
- GET `/api/payment-details` - Get payment details
- PUT `/api/payment-details` - Update payment details (Admin)

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  provider: ^6.1.1              # State management
  http: ^1.2.0                  # HTTP requests
  firebase_core: ^2.24.2        # Firebase core
  firebase_auth: ^4.16.0        # Firebase authentication
  firebase_storage: ^11.6.0     # Firebase storage
  shared_preferences: ^2.2.2    # Local storage
  qr_flutter: ^4.1.0           # QR code generation
  qr_code_scanner: ^1.0.1      # QR code scanning
  image_picker: ^1.0.7         # Image picker
  intl: ^0.19.0                # Date formatting
  flutter_spinkit: ^5.2.0      # Loading animations
  shimmer: ^3.0.0              # Shimmer effects
```

## Testing

### Test Login Credentials
After setting up the backend, you can register users:

**Admin:**
- Email: admin@financeapp.com
- Password: admin123
- Role: admin

**Customer:**
- Email: customer@financeapp.com
- Password: customer123
- Role: customer

## Features in Detail

### Admin Dashboard
- View total loans, active loans, completed loans
- See collection percentage
- Search customers by name, ID, or mobile
- Quick access to add new loans
- Update payment settings (QR, UPI, Bank details)

### Customer Dashboard
- View active loan summary
- See total amount, remaining amount, daily payment
- Progress bar showing completion percentage
- Quick actions: Make Payment, View Milestones
- List of all loans (active and completed)

### Add Loan Screen
- Enter customer details (ID, name, mobile)
- Set loan amount (principal)
- Set interest rate (annual %)
- Set total days/duration
- Choose payment frequency
- Automatically calculates daily amount and total

### Loan Details Screen
- Complete loan information
- Payment history with verification status
- Progress tracking
- Customer details
- Payment schedule

### Make Payment Screen
- View loan summary
- Enter payment amount (daily, extra, or full)
- Choose payment method
- View payment details (QR/UPI/Bank)
- Add transaction ID (optional)
- Confirm payment

### Milestones Screen
- Visual representation of all payment days
- Color-coded status:
  - Green (Paid): Payment completed
  - Yellow (Due Today): Available for payment
  - Red (Overdue): Missed payment
  - Grey (Locked): Future day, locked
- 24-hour unlock system per day
- Progress percentage
- Days completed counter

## Customization

### Colors
Edit `lib/constants/app_constants.dart` to change app colors:
```dart
static const Color primaryColor = Color(0xFF2196F3);
static const Color secondaryColor = Color(0xFF03A9F4);
static const Color accentColor = Color(0xFFFF9800);
```

### Payment Frequencies
Add or modify payment frequencies in `app_constants.dart`:
```dart
static const List<String> paymentFrequencies = [
  'daily',
  'weekly',
  'monthly',
  'yearly',
];
```

## Troubleshooting

### Common Issues

1. **API Connection Failed**
   - Check if backend is running
   - Verify API URL in `app_constants.dart`
   - Check network connectivity

2. **Build Errors**
   - Run `flutter clean`
   - Run `flutter pub get`
   - Restart IDE

3. **Firebase Issues**
   - Verify Firebase configuration files
   - Check package names match
   - Rebuild the app

4. **Image Picker Not Working**
   - Add permissions to `AndroidManifest.xml` and `Info.plist`
   - Request runtime permissions

## Next Steps

1. **Backend Setup**: Set up Express.js backend with MongoDB
2. **Firebase Configuration**: Complete Firebase setup for auth and storage
3. **Testing**: Test all features thoroughly
4. **Deployment**: Prepare for production deployment

## Support

For issues or questions:
- Check the documentation
- Review the code comments
- Consult Flutter documentation: https://flutter.dev/docs

## License

This project is for educational and commercial use.

