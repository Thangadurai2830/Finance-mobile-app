import 'package:flutter/material.dart';
import 'constants/app_constants.dart';
import 'services/auth_service.dart';
import 'screens/splash_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/admin/admin_dashboard_screen.dart';
import 'screens/customer/customer_dashboard_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase (uncomment when ready)
  // await Firebase.initializeApp();
  
  // Initialize auth service
  await AuthService().initialize();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppConstants.primaryColor,
          brightness: Brightness.light,
          primary: AppConstants.primaryColor,
          secondary: AppConstants.secondaryColor,
          error: AppConstants.errorColor,
          surface: AppConstants.surfaceColor,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: AppConstants.backgroundColorLight,
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          elevation: 0,
          backgroundColor: AppConstants.primaryColor,
          foregroundColor: AppConstants.textWhite,
          iconTheme: IconThemeData(color: AppConstants.textWhite),
          titleTextStyle: TextStyle(
            color: AppConstants.textWhite,
            fontSize: AppConstants.fontSizeTitle,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
        cardTheme: CardThemeData(
          elevation: 2,
          color: AppConstants.cardBackgroundColor,
          shadowColor: Colors.black.withOpacity(0.1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          ),
          margin: const EdgeInsets.symmetric(
            horizontal: AppConstants.paddingMedium,
            vertical: AppConstants.paddingSmall,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppConstants.cardBackgroundColor,
          labelStyle: const TextStyle(
            color: AppConstants.primaryColor,
            fontWeight: FontWeight.w500,
          ),
          hintStyle: TextStyle(color: AppConstants.textHint),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
            borderSide: const BorderSide(
              color: AppConstants.inputBorderColor,
              width: 1.5,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
            borderSide: const BorderSide(
              color: AppConstants.inputBorderColor,
              width: 1.5,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
            borderSide: const BorderSide(
              color: AppConstants.primaryColor,
              width: 2,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
            borderSide: const BorderSide(
              color: AppConstants.errorColor,
              width: 1.5,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
            borderSide: const BorderSide(
              color: AppConstants.errorColor,
              width: 2,
            ),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppConstants.primaryColor,
            foregroundColor: AppConstants.textWhite,
            elevation: 2,
            shadowColor: AppConstants.primaryColor.withOpacity(0.3),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.paddingLarge,
              vertical: 14,
            ),
            textStyle: const TextStyle(
              fontSize: AppConstants.fontSizeLarge,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: AppConstants.primaryColor,
            textStyle: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: AppConstants.fontSizeMedium,
            ),
          ),
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            color: AppConstants.textPrimary,
            fontWeight: FontWeight.bold,
          ),
          headlineMedium: TextStyle(
            color: AppConstants.textPrimary,
            fontWeight: FontWeight.bold,
          ),
          bodyLarge: TextStyle(
            color: AppConstants.textPrimary,
          ),
          bodyMedium: TextStyle(
            color: AppConstants.textPrimary,
          ),
          bodySmall: TextStyle(
            color: AppConstants.textSecondary,
          ),
        ),
      ),
      home: const SplashScreen(
        nextScreen: AuthCheckScreen(),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

class AuthCheckScreen extends StatelessWidget {
  const AuthCheckScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    
    // Check if user is logged in
    if (authService.isLoggedIn && authService.currentUser != null) {
      final user = authService.currentUser!;
      
      // Navigate based on user role
      if (user.isAdmin) {
        return const AdminDashboardScreen();
      } else {
        return const CustomerDashboardScreen();
      }
    }
    
    // Not logged in, show login screen
    return const LoginScreen();
  }
}

