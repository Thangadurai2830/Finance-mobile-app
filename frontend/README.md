# Finance App - Flutter Frontend

A comprehensive finance management application that allows admins to manage loans and customers to track and make payments with a milestone-based system.

## Features

### 👨‍💼 Admin Features
- ✅ Dashboard with statistics (total loans, active, completed, collection %)
- ✅ Add new loans with customizable terms
- ✅ View all customers and their loans
- ✅ Track payment history and verify payments
- ✅ Update payment details (QR code, UPI ID, Bank details)
- ✅ Search customers by name, ID, or mobile number
- ✅ Detailed loan view with payment history

### 👤 Customer Features
- ✅ Dashboard with active loan summary
- ✅ Make payments (daily, extra, or full amount)
- ✅ Multiple payment methods (UPI, QR Code, Bank Transfer)
- ✅ View payment milestones with 24-hour unlock system
- ✅ Track remaining amount and days
- ✅ Progress visualization
- ✅ Payment history

### 🎯 Key Concepts

**Milestone System**: Each payment day unlocks for 24 hours. Days are color-coded:
- 🟢 **Green (Paid)**: Payment completed
- 🟡 **Yellow (Today)**: Available for payment (24-hour window)
- 🔴 **Red (Overdue)**: Past due, not yet paid
- ⚪ **Grey (Locked)**: Future days, not yet available

**Payment Flexibility**: Customers can pay:
- Daily amount (as scheduled)
- Extra amount (pay ahead)
- Full remaining amount (close loan early)

## Screenshots

> Add screenshots here after building the app

## Technology Stack

- **Framework**: Flutter 3.10.1+
- **Language**: Dart
- **State Management**: Provider
- **HTTP Client**: http package
- **Backend**: Express.js + MongoDB
- **Cloud**: Firebase (Auth & Storage)
- **Local Storage**: SharedPreferences

## Getting Started

### Prerequisites

- Flutter SDK (3.10.1 or higher)
- Dart SDK
- Android Studio / VS Code
- Backend API running

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd frontend
```

2. Install dependencies:
```bash
flutter pub get
```

3. Update API URL in `lib/constants/app_constants.dart`:
```dart
static const String baseUrl = 'http://your-api-url:3000/api';
```

4. Add your logo image to `assets/images/logo.png`

5. Run the app:
```bash
flutter run
```

## Configuration

### Update Backend URL
Edit `lib/constants/app_constants.dart`:
```dart
static const String baseUrl = 'http://localhost:3000/api';
```

### Firebase Setup (Optional)
1. Create Firebase project
2. Add Android/iOS apps
3. Download config files
4. Uncomment Firebase initialization in `main.dart`

## Project Structure

```
lib/
├── constants/          # App constants
├── models/            # Data models
├── services/          # API services
├── screens/           # UI screens
│   ├── auth/         # Login & Register
│   ├── admin/        # Admin screens
│   └── customer/     # Customer screens
└── main.dart         # Entry point
```

## Key Features Explained

### Admin Workflow
1. Login as admin
2. View dashboard with statistics
3. Add new loan (customer details + loan terms)
4. Monitor all loans and payments
5. Update payment settings (QR, UPI, Bank)
6. Verify customer payments

### Customer Workflow
1. Login as customer
2. View active loan on dashboard
3. Navigate to payment screen
4. Select payment method and amount
5. Enter transaction details
6. Confirm payment
7. Track milestones

### Milestone System
- Days unlock one at a time (24-hour window)
- Today's payment is always available
- Missed payments show as overdue (red)
- Future payments are locked (grey)
- Paid days show as completed (green)

## API Endpoints

### Authentication
- `POST /api/auth/login` - Login
- `POST /api/auth/register` - Register

### Loans
- `GET /api/loans` - Get all loans (Admin)
- `GET /api/loans/customer/:customerId` - Get customer loans
- `POST /api/loans` - Create loan (Admin)

### Payments
- `POST /api/payments` - Make payment
- `PUT /api/payments/:id/verify` - Verify payment (Admin)

### Payment Details
- `GET /api/payment-details` - Get details
- `PUT /api/payment-details` - Update details (Admin)

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  provider: ^6.1.1
  http: ^1.2.0
  firebase_core: ^2.24.2
  firebase_auth: ^4.16.0
  firebase_storage: ^11.6.0
  shared_preferences: ^2.2.2
  qr_flutter: ^4.1.0
  qr_code_scanner: ^1.0.1
  image_picker: ^1.0.7
  intl: ^0.19.0
  flutter_spinkit: ^5.2.0
  shimmer: ^3.0.0
```

## Building for Production

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## Testing

Run tests:
```bash
flutter test
```

## Troubleshooting

### Common Issues

**API Connection Failed**
- Verify backend is running
- Check API URL in constants
- Test network connectivity

**Build Errors**
```bash
flutter clean
flutter pub get
```

**Firebase Issues**
- Verify configuration files
- Check package names
- Rebuild project

## Contributing

1. Fork the repository
2. Create feature branch (`git checkout -b feature/amazing-feature`)
3. Commit changes (`git commit -m 'Add amazing feature'`)
4. Push to branch (`git push origin feature/amazing-feature`)
5. Open Pull Request

## Documentation

For detailed documentation, see [SETUP_GUIDE.md](SETUP_GUIDE.md)

## License

This project is licensed under the MIT License.

## Support

For support and questions:
- Open an issue on GitHub
- Contact: support@financeapp.com

---

Built with ❤️ using Flutter
