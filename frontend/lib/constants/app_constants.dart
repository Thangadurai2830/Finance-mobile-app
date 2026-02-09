import 'package:flutter/material.dart';

class AppConstants {
  // App Info
  static const String appName = 'Finance App';
  static const String appVersion = '1.0.0';

  // API URLs (Update these with your backend URL)
  static const String baseUrl = 'http://localhost:3000/api';
  static const String authUrl = '$baseUrl/auth';
  static const String userUrl = '$baseUrl/users';
  static const String loanUrl = '$baseUrl/loans';
  static const String paymentUrl = '$baseUrl/payments';
  static const String paymentDetailsUrl = '$baseUrl/payment-details';

  // Roles
  static const String adminRole = 'admin';
  static const String customerRole = 'customer';

  // Payment Frequencies
  static const List<String> paymentFrequencies = [
    'daily',
    'weekly',
    'monthly',
    'yearly',
  ];

  // Payment Methods
  static const List<String> paymentMethods = [
    'upi',
    'qr',
    'bank',
  ];

  // Loan Status
  static const String statusActive = 'active';
  static const String statusCompleted = 'completed';
  static const String statusOverdue = 'overdue';

  // Colors - Professional Finance Theme
  // Primary Colors - Refined Blue Palette
  static const Color primaryColor = Color(0xFF1565C0); // Professional deep blue
  static const Color primaryLight = Color(0xFF42A5F5); // Light blue
  static const Color primaryDark = Color(0xFF0D47A1); // Dark blue
  static const Color secondaryColor = Color(0xFF64B5F6); // Secondary blue
  static const Color accentColor = Color(0xFF1565C0); // Accent blue
  
  // Background Colors - Professional Grays
  static const Color backgroundColor = Color(0xFF2C2C2C); // Dark gray background
  static const Color backgroundColorLight = Color(0xFFF5F5F5); // Light gray for screens
  static const Color cardBackgroundColor = Colors.white; // Pure white cards
  static const Color surfaceColor = Color(0xFFFAFAFA); // Surface gray
  
  // Icon & Accent Backgrounds
  static const Color lightBlueBackground = Color(0xFFE3F2FD); // Light blue for icons
  static const Color iconBackground = Color(0xFFE8F4FD); // Subtle icon background
  
  // Status Colors - Professional & Accessible
  static const Color successColor = Color(0xFF2E7D32); // Professional green
  static const Color successLight = Color(0xFF4CAF50); // Light green
  static const Color errorColor = Color(0xFFC62828); // Professional red
  static const Color errorLight = Color(0xFFE53935); // Light red
  static const Color warningColor = Color(0xFFF57C00); // Professional orange
  static const Color warningLight = Color(0xFFFF9800); // Light orange
  static const Color infoColor = Color(0xFF1565C0); // Info blue
  
  // Text Colors - Professional Contrast
  static const Color textPrimary = Color(0xFF212121); // Dark text
  static const Color textSecondary = Color(0xFF757575); // Gray text
  static const Color textHint = Color(0xFF9E9E9E); // Hint text
  static const Color textWhite = Colors.white; // White text
  
  // Border & Divider Colors
  static const Color borderColor = Color(0xFFE0E0E0); // Light border
  static const Color dividerColor = Color(0xFFBDBDBD); // Divider gray
  static const Color inputBorderColor = Color(0xFF1565C0); // Input border blue

  // Gradients - Professional & Subtle
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
  );
  
  static const LinearGradient primaryGradientDark = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0D47A1), Color(0xFF1565C0)],
  );

  static const LinearGradient successGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2E7D32), Color(0xFF4CAF50)],
  );

  static const LinearGradient warningGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFF57C00), Color(0xFFFF9800)],
  );
  
  static const LinearGradient errorGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFC62828), Color(0xFFE53935)],
  );

  // Spacing
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;

  // Border Radius
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
  static const double radiusXLarge = 24.0;

  // Font Sizes
  static const double fontSizeSmall = 12.0;
  static const double fontSizeMedium = 14.0;
  static const double fontSizeLarge = 16.0;
  static const double fontSizeXLarge = 18.0;
  static const double fontSizeTitle = 20.0;
  static const double fontSizeHeading = 24.0;

  // Animation Duration
  static const Duration animationDuration = Duration(milliseconds: 300);

  // SharedPreferences Keys
  static const String keyToken = 'token';
  static const String keyUserId = 'userId';
  static const String keyUserRole = 'userRole';
  static const String keyIsLoggedIn = 'isLoggedIn';

  // Validation
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 20;
  static const int minNameLength = 3;
  static const int phoneNumberLength = 10;

  // Date Formats
  static const String dateFormat = 'dd MMM yyyy';
  static const String dateTimeFormat = 'dd MMM yyyy, hh:mm a';
  static const String timeFormat = 'hh:mm a';

  // Messages
  static const String msgLoginSuccess = 'Login successful';
  static const String msgLoginFailed = 'Login failed';
  static const String msgRegistrationSuccess = 'Registration successful';
  static const String msgRegistrationFailed = 'Registration failed';
  static const String msgLogoutSuccess = 'Logout successful';
  static const String msgNoInternet = 'No internet connection';
  static const String msgSomethingWentWrong = 'Something went wrong';
  static const String msgPaymentSuccess = 'Payment recorded successfully';
  static const String msgPaymentFailed = 'Payment failed';
  static const String msgLoanCreated = 'Loan created successfully';
  static const String msgLoanUpdated = 'Loan updated successfully';
  static const String msgConfirmLogout = 'Are you sure you want to logout?';

  // Helper Methods
  static String getPaymentFrequencyLabel(String frequency) {
    switch (frequency) {
      case 'daily':
        return 'Daily';
      case 'weekly':
        return 'Weekly';
      case 'monthly':
        return 'Monthly';
      case 'yearly':
        return 'Yearly';
      default:
        return frequency;
    }
  }

  static String getPaymentMethodLabel(String method) {
    switch (method) {
      case 'upi':
        return 'UPI';
      case 'qr':
        return 'QR Code';
      case 'bank':
        return 'Bank Transfer';
      default:
        return method;
    }
  }

  static Color getStatusColor(String status) {
    switch (status) {
      case statusActive:
        return infoColor;
      case statusCompleted:
        return successColor;
      case statusOverdue:
        return errorColor;
      default:
        return Colors.grey;
    }
  }

  static String getStatusLabel(String status) {
    switch (status) {
      case statusActive:
        return 'Active';
      case statusCompleted:
        return 'Completed';
      case statusOverdue:
        return 'Overdue';
      default:
        return status;
    }
  }
}

