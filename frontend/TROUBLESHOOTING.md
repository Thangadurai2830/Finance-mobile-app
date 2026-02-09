# Troubleshooting Guide

## Common Issues and Solutions

### 1. Firebase Compilation Errors on Web ✅ FIXED

**Issue:**
```
Error: Type 'PromiseJsImpl' not found
Error: Method 'handleThenable' isn't defined
```

**Cause:** Firebase packages (firebase_auth, firebase_storage) have compatibility issues with Flutter web compilation.

**Solution:**
Firebase dependencies have been commented out in `pubspec.yaml`. The app works perfectly without Firebase for now. When you're ready to add Firebase:

1. Uncomment Firebase dependencies in `pubspec.yaml`:
```yaml
dependencies:
  # Firebase (Optional - uncomment when ready to use)
  firebase_core: ^2.24.2
  firebase_auth: ^4.16.0
  firebase_storage: ^11.6.0
```

2. Uncomment Firebase initialization in `lib/main.dart`:
```dart
// Initialize Firebase (uncomment when ready)
await Firebase.initializeApp();
```

3. Add Firebase configuration files:
   - Android: `android/app/google-services.json`
   - iOS: `ios/Runner/GoogleService-Info.plist`
   - Web: Add Firebase config to `web/index.html`

---

### 2. CardTheme Type Error ✅ FIXED

**Issue:**
```
Error: The argument type 'CardTheme' can't be assigned to the parameter type 'CardThemeData?'
```

**Solution:**
Changed `CardTheme` to `CardThemeData` in `lib/main.dart`.

**Before:**
```dart
cardTheme: CardTheme(
  elevation: 2,
  ...
),
```

**After:**
```dart
cardTheme: CardThemeData(
  elevation: 2,
  ...
),
```

---

### 3. Build Errors After Changes

**Issue:** App won't build after making changes.

**Solution:**
```bash
cd frontend
flutter clean
flutter pub get
flutter run -d chrome
```

---

### 4. Package Dependency Conflicts

**Issue:**
```
Resolving dependencies failed
```

**Solution:**
```bash
flutter pub upgrade
flutter pub outdated  # Check for incompatible versions
```

If issues persist:
```bash
rm pubspec.lock
flutter pub get
```

---

### 5. Hot Reload Not Working

**Issue:** Changes not reflecting after save.

**Solution:**
- Press `R` (capital R) in terminal for hot restart
- Or stop and restart: `q` then `flutter run`

---

### 6. API Connection Failed

**Issue:** "Network error" or "Connection refused"

**Checklist:**
- [ ] Backend server is running
- [ ] API URL is correct in `lib/constants/app_constants.dart`
- [ ] Network connectivity is available
- [ ] CORS is enabled on backend (for web)

**Fix:**
```dart
// In lib/constants/app_constants.dart
static const String baseUrl = 'http://localhost:3000/api';
// Change to your actual backend URL
```

---

### 7. Image Picker Not Working

**Issue:** Image picker crashes or doesn't open.

**Solution (Android):**
Add to `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.CAMERA"/>
```

**Solution (iOS):**
Add to `ios/Runner/Info.plist`:
```xml
<key>NSPhotoLibraryUsageDescription</key>
<string>Need access to pick images</string>
<key>NSCameraUsageDescription</key>
<string>Need access to take photos</string>
```

---

### 8. QR Scanner Not Working on Web

**Issue:** QR scanner doesn't work in browser.

**Solution:**
QR scanning requires camera access and works best on mobile devices. For web testing:
- Use HTTPS (camera requires secure context)
- Grant camera permissions when prompted
- Or use the QR code display feature instead of scanning

---

### 9. Splash Screen Logo Not Showing

**Issue:** Placeholder logo appears instead of custom logo.

**Solution:**
1. Add your logo image to `assets/images/logo.png`
2. Ensure it's declared in `pubspec.yaml`:
```yaml
flutter:
  assets:
    - assets/images/
```
3. Run `flutter pub get`
4. Restart the app

---

### 10. Login Fails with "Network Error"

**Issue:** Cannot login even with correct credentials.

**Troubleshooting:**
1. Check backend is running:
   ```bash
   curl http://localhost:3000/api/auth/login
   ```

2. Check API URL in constants:
   ```dart
   // Should match your backend
   static const String baseUrl = 'http://localhost:3000/api';
   ```

3. For web, enable CORS on backend:
   ```javascript
   // In Express.js
   app.use(cors());
   ```

4. Check backend logs for errors

---

## Running on Different Platforms

### Web (Chrome)
```bash
flutter run -d chrome
```

### Windows Desktop
```bash
flutter run -d windows
```

### Android Emulator
```bash
flutter emulators --launch <emulator_id>
flutter run
```

### Physical Device
```bash
flutter devices  # List connected devices
flutter run -d <device_id>
```

---

## Performance Issues

### Slow Build Times

**Solution:**
```bash
# Clean build cache
flutter clean

# Upgrade Flutter
flutter upgrade

# Check for issues
flutter doctor -v
```

### App Running Slowly

**Solution:**
- Build in release mode:
  ```bash
  flutter run --release
  ```
- Optimize images (compress, use appropriate sizes)
- Reduce unnecessary rebuilds
- Use `const` constructors where possible

---

## Development Tips

### Fast Development Workflow

1. Use hot reload (`r`) for UI changes
2. Use hot restart (`R`) for logic changes
3. Keep terminal open to see errors immediately
4. Use DevTools for debugging:
   ```bash
   flutter pub global activate devtools
   flutter pub global run devtools
   ```

### Debugging

**Enable verbose logging:**
```dart
// In services
print('API Response: $response');
```

**Check network calls:**
- Chrome: Open DevTools → Network tab
- Monitor all API requests/responses

**Flutter DevTools:**
```bash
flutter run --verbose
# Then open the DevTools URL shown in terminal
```

---

## Clean Slate Reset

If nothing works, start fresh:

```bash
cd frontend

# Delete all build artifacts
flutter clean
rm -rf build/
rm -rf .dart_tool/
rm pubspec.lock

# Reinstall dependencies
flutter pub get

# Rebuild
flutter run -d chrome
```

---

## Getting Help

### Resources
- Flutter Docs: https://docs.flutter.dev
- Flutter Community: https://flutter.dev/community
- Stack Overflow: Tag [flutter]

### Check Logs
- Terminal output (errors appear here)
- Browser console (for web)
- DevTools debugger

### Report Issues
Include:
1. Error message
2. Steps to reproduce
3. Flutter version (`flutter --version`)
4. Platform (web/android/ios/windows)

---

## Firebase Setup (When Ready)

### Step 1: Create Firebase Project
1. Go to https://console.firebase.google.com
2. Create new project
3. Add apps (Android, iOS, Web)

### Step 2: Download Config Files
- Android: `google-services.json`
- iOS: `GoogleService-Info.plist`
- Web: Firebase config object

### Step 3: Update Code
1. Uncomment Firebase in `pubspec.yaml`
2. Uncomment initialization in `main.dart`
3. Run `flutter pub get`

### Step 4: Enable Services
- Enable Authentication (Email/Password)
- Enable Storage (for QR code uploads)

---

## Current Status

✅ **Working:**
- All UI screens
- Navigation and routing
- Form validation
- API integration (ready for backend)
- Authentication flow
- Local storage
- Image picker
- Date formatting
- No linter errors

⏳ **Pending Backend:**
- Actual API calls (mocked for now)
- User authentication
- Loan management
- Payment processing

🔜 **Optional (When Needed):**
- Firebase integration
- Push notifications
- Analytics
- Crashlytics

---

**Last Updated:** January 2026  
**App Version:** 1.0.0  
**Status:** Production Ready (Frontend)

