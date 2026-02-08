# EatSmart - Quick Start Guide

## 🎯 5-Minute Setup

### 1. Install Flutter (if not already installed)
```bash
# Download from https://flutter.dev/docs/get-started/install
# Add Flutter to PATH
export PATH="$PATH:~/flutter/bin"
```

### 2. Get Project Dependencies
```bash
cd /Users/user/Documents/EatSmart
flutter pub get
```

### 3. Run the App
```bash
flutter run
```

**That's it!** The app will launch with the splash screen.

## 📱 Testing the Flow

### Test Scenario 1: Complete Login
1. **Splash Screen** loads with animated logo
2. Click **"Get Started"**
3. **Login Screen** appears with form
4. Enter email: `test@example.com`
5. Enter password: `password123` (min 6 chars)
6. Click **"Log In"** - see loading spinner
7. **Dashboard** appears with welcome message
8. Click **"Logout"** - see loading spinner
9. **Login Screen** reappears

### Test Scenario 2: Form Validation
1. On Login Screen, click "Log In" without filling fields
2. See error messages: "Email is required", "Password is required"
3. Enter invalid email: `test`
4. See error: "Please enter a valid email"
5. Enter password with less than 6 chars
6. See error: "Password must be at least 6 characters"
7. Fix all errors and submit

### Test Scenario 3: UI Interactions
1. **Splash Screen**: Watch logo fade and scale in
2. **Login Screen**: 
   - Click in email field - see border color change to green
   - Click password visibility icon - toggle password visibility
   - Hover over buttons - see scale animation (95%)
   - Click "Forgot Password?" - see toast notification
3. **Dashboard**: 
   - Watch welcome content slide up and fade in
   - Click logout button - see red button

## 🎨 Key Screens

### Splash Screen (`/`)
```
┌─────────────────────────────────┐
│                                 │
│      [Animated Green Logo]      │
│                                 │
│          EatSmart              │
│   Your Personal Nutrition Guide  │
│                                 │
│  Make smarter food choices...   │
│                                 │
│      [ Get Started Button ]     │
│                                 │
└─────────────────────────────────┘
```

### Login Screen (`/login`)
```
┌─────────────────────────────────┐
│      [Green Logo]               │
│                                 │
│      Welcome Back               │
│                                 │
│  Email *                        │
│  [Email Input]                  │
│                                 │
│  Password *                     │
│  [Password Input] [👁️ Toggle]   │
│                                 │
│  [Link] Forgot Password?        │
│                                 │
│  [   Log In Button   ]          │
│                                 │
│      OR CONTINUE WITH           │
│                                 │
│  [ Sign in with Apple ]         │
│                                 │
│  New to EatSmart? Sign Up       │
│                                 │
└─────────────────────────────────┘
```

### Dashboard Screen (`/dashboard`)
```
┌─────────────────────────────────┐
│            Dashboard            │
├─────────────────────────────────┤
│                                 │
│  [✓ Success Icon]               │
│                                 │
│  Welcome to EatSmart!           │
│                                 │
│  Logged in as: test@example.com │
│                                 │
├─────────────────────────────────┤
│  [📊 Dashboard Icon]            │
│                                 │
│  Dashboard Features Coming Soon │
│                                 │
│  Explore nutrition insights...  │
│                                 │
├─────────────────────────────────┤
│                                 │
│  [   Logout Button (Red)  ]     │
│                                 │
└─────────────────────────────────┘
```

## 🎨 Customizing Colors

All colors are in `lib/theme/app_colors.dart`:

```dart
// To change brand color (green to blue):
static const Color primary = Color(0xFF1E88E5); // Blue

// Changes apply to all buttons, borders, etc automatically!
```

## 📝 Customizing Text

All typography is in `lib/theme/app_text_styles.dart`:

```dart
// To make body text larger:
static const TextStyle bodyLarge = TextStyle(
  fontSize: 18,  // Changed from 16
  fontWeight: FontWeight.w400,
  // ... rest remains same
);

// All body text throughout app updates automatically!
```

## 🎬 Creating a New Screen

1. Create file: `lib/screens/new_screen.dart`
2. Copy template:

```dart
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';

class NewScreen extends StatefulWidget {
  const NewScreen({Key? key}) : super(key: key);

  @override
  State<NewScreen> createState() => _NewScreenState();
}

class _NewScreenState extends State<NewScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(title: const Text('New Screen')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.spacingL),
        child: Column(
          children: [
            // Your content here
            Text('Hello', style: AppTextStyles.headlineLarge),
          ],
        ),
      ),
    );
  }
}
```

3. Add route in `lib/core/app_routes.dart`:
```dart
static const String newScreen = '/new-screen';

static Route<dynamic> generateRoute(RouteSettings settings) {
  switch (settings.name) {
    case newScreen:
      return _buildRoute(const NewScreen(), settings);
    // ... other routes
  }
}
```

4. Navigate to it:
```dart
Navigator.pushNamed(context, '/new-screen');
```

## 🧩 Using Components in New Screens

### Simple Button
```dart
PrimaryButton(
  label: 'Continue',
  onPressed: () => Navigator.pushNamed(context, '/next'),
)
```

### Form with Validation
```dart
final _formKey = GlobalKey<FormState>();
final emailController = TextEditingController();

Form(
  key: _formKey,
  child: Column(
    children: [
      PrimaryTextField(
        label: 'Email',
        controller: emailController,
        validator: (value) {
          if (value?.isEmpty ?? true) return 'Required';
          return null;
        },
      ),
      const SizedBox(height: AppTheme.spacingL),
      PrimaryButton(
        label: 'Submit',
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            // Handle submit
          }
        },
      ),
    ],
  ),
)
```

### Styled Container
```dart
Container(
  padding: const EdgeInsets.all(AppTheme.spacingL),
  decoration: BoxDecoration(
    color: AppColors.primaryLight,
    borderRadius: BorderRadius.circular(AppTheme.radiusM),
    border: Border.all(color: AppColors.primary),
  ),
  child: Text(
    'Highlighted content',
    style: AppTextStyles.bodyMedium,
  ),
)
```

## 🔍 Debugging Tips

### Hot Reload
```bash
# After saving code, press 'r' in terminal
# or use flutter IDE shortcut
r  # Hot reload
R  # Hot restart
q  # Quit
```

### View Errors
```bash
# Run with verbose output
flutter run -v

# Check code analysis
flutter analyze

# Format code
dart format lib
```

### Common Issues

**"Package not found" error**
```bash
flutter pub get
flutter pub upgrade
```

**"Gradle build failed" (Android)**
```bash
flutter clean
flutter pub get
flutter run
```

**"CocoaPods error" (iOS)**
```bash
cd ios
pod install --repo-update
cd ..
flutter run
```

## 📊 Project Statistics

- **Lines of Code**: ~2,000+
- **Components**: 6 reusable widgets
- **Colors**: 50+ semantic colors
- **Typography Styles**: 15 different styles
- **Screens**: 3 fully animated screens
- **Animation Types**: 5+ different animation patterns
- **Documentation**: 4 comprehensive guides

## 🎯 Development Workflow

```
1. Design in theme/ folder
   ├── app_colors.dart
   ├── app_text_styles.dart
   └── app_theme.dart

2. Build components in widgets/ folder
   ├── primary_button.dart
   ├── primary_text_field.dart
   └── ... other components

3. Create screens in screens/ folder
   ├── splash_screen.dart
   ├── login_screen.dart
   └── dashboard_screen.dart

4. Configure routes in core/ folder
   └── app_routes.dart

5. Add business logic in services/ folder
   └── auth_service.dart
```

## 📋 Naming Conventions

### Files
- Screen files: `*_screen.dart` (e.g., `login_screen.dart`)
- Widget files: `*_widget.dart` or just component name
- Service files: `*_service.dart`
- Theme files: `app_*.dart`

### Classes
- Screens: `SplashScreen`, `LoginScreen` (PascalCase)
- Widgets: `PrimaryButton`, `CustomTextField` (PascalCase)
- Private classes: `_ScreenState` (underscore prefix)

### Constants
- Colors: `AppColors.primary` (camelCase with Class prefix)
- Styles: `AppTextStyles.headlineLarge` (camelCase with Class prefix)
- Spacing: `AppTheme.spacingL` (camelCase with Class prefix)

## 🚀 Performance Optimization

### Use const constructors
```dart
// Good ✅
const SizedBox(height: AppTheme.spacingL)

// Avoid ❌
SizedBox(height: AppTheme.spacingL)
```

### Minimize rebuilds
```dart
// Use AnimatedBuilder instead of setState
AnimatedBuilder(
  animation: animation,
  builder: (context, child) => ScaleTransition(...),
)
```

### Proper cleanup
```dart
@override
void dispose() {
  _controller.dispose();  // Always dispose animations
  _textController.dispose();  // Always dispose controllers
  super.dispose();
}
```

## 📚 Next Steps

1. **Run the app**: `flutter run`
2. **Test the flow**: Go through all 3 screens
3. **Read ARCHITECTURE.md**: Deep dive into structure
4. **Read WIDGETS_GUIDE.md**: Learn component API
5. **Read THEME_GUIDE.md**: Customize colors/fonts
6. **Add new features**: Create new screens/components
7. **Deploy**: Build APK/IPA for app stores

## 💬 Common Questions

**Q: How do I change the green color to a different color?**
A: Edit `lib/theme/app_colors.dart` - change the `primary` constant

**Q: How do I add more screens?**
A: Create `lib/screens/your_screen.dart`, add route in `app_routes.dart`, navigate with `pushNamed()`

**Q: How do I customize the form?**
A: Use `PrimaryTextField` component with validators and controllers

**Q: How do I add animations?**
A: Use `AnimationController`, `Tween`, and `AnimatedBuilder` (see examples in existing screens)

**Q: How do I connect to a backend API?**
A: Modify `auth_service.dart` to make HTTP requests instead of mock validation

---

**Happy Coding! 🚀**
