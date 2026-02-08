# EatSmart Architecture Documentation

## Project Structure

```
lib/
├── core/
│   └── app_routes.dart          # Route management and navigation
├── theme/
│   ├── app_colors.dart          # Color palette definition
│   ├── app_text_styles.dart     # Typography system
│   └── app_theme.dart           # Theme configuration
├── screens/
│   ├── splash_screen.dart       # Onboarding splash screen
│   ├── login_screen.dart        # User authentication
│   └── dashboard_screen.dart    # Main app dashboard
├── widgets/
│   ├── primary_button.dart      # Primary action button
│   ├── secondary_button.dart    # Secondary action button
│   ├── primary_text_field.dart  # Input field component
│   ├── app_logo.dart           # Animated logo component
│   ├── social_button.dart      # Social login button
│   └── custom_divider.dart     # Divider with text
├── services/
│   └── auth_service.dart       # Authentication logic
└── main.dart                   # Application entry point
```

## Theme System

### Color Palette (`app_colors.dart`)
- **Primary**: `#1FD655` (Bright Green) - Main brand color
- **Secondary**: `#2C2C2C` (Dark Gray) - Supporting color
- **Semantic Colors**: Error, Success, Warning, Info
- **Text Colors**: Primary, Secondary, Hint
- **Overlay Colors**: Transparent black overlays (30%, 50%)

### Typography (`app_text_styles.dart`)
Follows Material Design 3 specifications:
- **Display Styles**: Large, Medium, Small (32px-24px)
- **Headline Styles**: Large, Medium, Small (20px-16px)
- **Title Styles**: Large, Medium, Small (16px-12px)
- **Body Styles**: Large, Medium, Small (16px-12px)
- **Label Styles**: Large, Medium, Small (14px-11px)

### Theme Configuration (`app_theme.dart`)
- Consistent spacing constants (XS: 4px to XXL: 48px)
- Border radius definitions (XS: 4px to XXL: 999px)
- Animation durations (Fast: 200ms, Normal: 300ms, Slow: 500ms, Very Slow: 1000ms)
- Material Design 3 component theming

## Reusable Components

### 1. PrimaryButton
- Animated scale-down on press
- Loading state with spinner
- Customizable colors and disabled state
- Smooth transitions with ripple effect

### 2. SecondaryButton
- Outline button variant
- Same animation as primary button
- Customizable border and text colors

### 3. PrimaryTextField
- Animated border color on focus
- Label positioning above input
- Validation support
- Icon support (prefix/suffix)
- Password visibility toggle support

### 4. AppLogo
- Animated fade-in and scale
- Circular background with green accent
- Customizable size and animation duration

### 5. SocialButton
- Icon and text support
- Animation on press
- Used for social login options

### 6. CustomDivider
- Simple divider with optional text
- Used for "OR CONTINUE WITH" sections

## Screen Flow

### 1. Splash Screen (`splash_screen.dart`)
**Features:**
- App logo with fade and scale animation
- App title "EatSmart"
- Tagline: "Your Personal Nutrition Guide"
- Description text with benefits
- "Get Started" button with scale animation
- Smooth slide-up animation for text content

**Navigation:** → Login Screen

### 2. Login Screen (`login_screen.dart`)
**Features:**
- Animated fade-in and slide-up
- Email input field with validation
- Password input field with visibility toggle
- "Forgot Password" link
- Primary "Log In" button with loading state
- "Sign in with Apple" social button
- "Sign Up" link for new users
- Form validation with error messages
- Input error states

**Navigation:** → Dashboard (on success), Stay on Login (on failure)

### 3. Dashboard Screen (`dashboard_screen.dart`)
**Features:**
- Welcome message with user email
- Success indicator (checkmark icon)
- Placeholder for future dashboard features
- Red "Logout" button with loading state
- Smooth animations on entry

**Navigation:** → Login Screen (on logout)

## Authentication Service (`auth_service.dart`)

**Singleton Pattern Implementation**
- Manages user authentication state
- Mock login validation (email with @ and password ≥ 6 chars)
- Simulates network delay (1.5s for login, 0.5s for logout)

**Methods:**
- `login(email, password)`: Authenticates user
- `logout()`: Signs out user
- `isAuthenticated`: Boolean getter
- `currentUser`: String getter for user email

## Navigation System (`app_routes.dart`)

**Named Routes:**
- `/` - Splash screen
- `/login` - Login screen
- `/dashboard` - Dashboard screen

**Route Generation:**
- Uses `PageRouteBuilder` for custom transitions
- Implements fade transitions between screens
- Smooth 300ms transition duration
- Dynamic route fallback to splash screen

## Animation Framework

### Transition Effects
1. **Fade Transitions** - Screen-to-screen navigation (300ms)
2. **Scale Animations** - Button press feedback (200ms)
3. **Slide Animations** - Content entrance effects (300-500ms)
4. **Border Color Animation** - Input field focus (300ms)

### Animation Best Practices
- All animations use `SingleTickerProviderStateMixin` or `TickerProviderStateMixin`
- Proper disposal of `AnimationController` in `dispose()`
- Curved animations for natural motion (`Curves.easeInOut`, `Curves.easeOutCubic`, etc.)

## Best Flutter Practices Implemented

1. **State Management**
   - Proper use of `StatefulWidget` and `StatelessWidget`
   - `GlobalKey<FormState>` for form validation
   - `TextEditingController` for input management

2. **Performance**
   - Const constructors where applicable
   - Efficient rebuilds with AnimatedBuilder
   - Proper animation lifecycle management

3. **Accessibility**
   - Semantic HTML structure
   - Proper label associations
   - Color contrast compliance
   - Touch target sizes (56dp minimum)

4. **Code Organization**
   - Separation of concerns (theme, widgets, screens, services)
   - Reusable components with high customization
   - DRY (Don't Repeat Yourself) principle

5. **Error Handling**
   - Null safety throughout
   - Try-catch blocks for async operations
   - User-friendly error messages
   - Proper state cleanup in error cases

6. **User Experience**
   - Smooth animations and transitions
   - Loading indicators for async operations
   - Clear feedback on interactions
   - Form validation with specific error messages

## Running the Application

```bash
# Get dependencies
flutter pub get

# Run the app
flutter run

# Build for production
flutter build apk  # Android
flutter build ios  # iOS
```

## Future Enhancements

1. State management (Provider, Riverpod, Bloc)
2. Local storage (shared_preferences, Hive)
3. API integration with backend
4. Biometric authentication
5. More sophisticated error handling
6. Analytics integration
7. Push notifications
8. Dark mode support
9. Localization (i18n)
10. Feature modules with modular architecture
