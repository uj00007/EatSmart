# EatSmart Widget Guide

## Available Components and Usage

### 1. PrimaryButton

**Purpose:** Main action button for key user interactions

**Usage Example:**
```dart
PrimaryButton(
  label: 'Get Started',
  onPressed: () {
    // Handle action
  },
  isLoading: false,
  isEnabled: true,
)
```

**Parameters:**
- `label` (String, required): Button text
- `onPressed` (VoidCallback, required): Click handler
- `isLoading` (bool): Show loading spinner
- `isEnabled` (bool): Enable/disable button
- `padding` (EdgeInsetsGeometry): Custom padding
- `width` (double): Custom width
- `height` (double): Default 56px
- `textStyle` (TextStyle): Custom text style
- `backgroundColor` (Color): Custom background
- `foregroundColor` (Color): Custom text color

**Features:**
- Animated scale down on press (95% scale)
- Loading state with circular spinner
- Disabled state styling
- Customizable colors

---

### 2. SecondaryButton

**Purpose:** Secondary actions or optional interactions

**Usage Example:**
```dart
SecondaryButton(
  label: 'Cancel',
  onPressed: () {
    // Handle action
  },
)
```

**Parameters:**
- `label` (String, required): Button text
- `onPressed` (VoidCallback, required): Click handler
- `isEnabled` (bool): Enable/disable
- `padding` (EdgeInsetsGeometry): Custom padding
- `width` (double): Custom width
- `height` (double): Default 56px
- `borderColor` (Color): Custom border color
- `textColor` (Color): Custom text color
- `textStyle` (TextStyle): Custom text style

---

### 3. PrimaryTextField

**Purpose:** Main input field for forms with validation

**Usage Example:**
```dart
PrimaryTextField(
  label: 'Email',
  hint: 'hello@eatsmart.com',
  controller: emailController,
  keyboardType: TextInputType.emailAddress,
  validator: (value) {
    if (value?.isEmpty ?? true) return 'Email required';
    return null;
  },
  prefixIcon: const Icon(Icons.mail_outline),
  suffixIcon: const Icon(Icons.clear),
  onSuffixIconTap: () => emailController.clear(),
)
```

**Parameters:**
- `label` (String, required): Field label
- `hint` (String): Placeholder text
- `controller` (TextEditingController): Controller
- `validator` (Function): Validation function
- `keyboardType` (TextInputType): Input type
- `obscureText` (bool): Hide text
- `maxLines` (int): Max lines (default 1)
- `minLines` (int): Min lines (default 1)
- `prefixIcon` (Widget): Leading icon
- `suffixIcon` (Widget): Trailing icon
- `onSuffixIconTap` (VoidCallback): Suffix tap handler
- `onChanged` (Function): Value change handler
- `errorText` (String): Error message

**Features:**
- Animated border color on focus
- Label positioning above input
- Form validation support
- Icon support for prefix/suffix
- Password visibility integration

---

### 4. AppLogo

**Purpose:** Application branding logo with animations

**Usage Example:**
```dart
const AppLogo(
  size: 100,
  animate: true,
  animationDuration: AppTheme.durationSlow,
)
```

**Parameters:**
- `size` (double): Logo size (default 80px)
- `animate` (bool): Enable animation (default true)
- `animationDuration` (Duration): Animation length
- `animationCurve` (Curve): Animation curve

**Features:**
- Fade-in animation
- Scale-up animation
- Green circular background
- Customizable size

---

### 5. SocialButton

**Purpose:** Social media authentication buttons

**Usage Example:**
```dart
SocialButton(
  label: 'Sign in with Apple',
  icon: Icons.apple,
  onPressed: () {
    // Handle Apple sign-in
  },
  backgroundColor: AppColors.secondary,
  textColor: AppColors.white,
)
```

**Parameters:**
- `label` (String, required): Button text
- `icon` (IconData, required): Leading icon
- `onPressed` (VoidCallback, required): Click handler
- `backgroundColor` (Color): Background color
- `textColor` (Color): Text color
- `iconColor` (Color): Icon color

**Features:**
- Icon and text layout
- Animated press effect
- Full-width button

---

### 6. CustomDivider

**Purpose:** Decorative divider with optional text

**Usage Example:**
```dart
const CustomDivider(
  text: 'OR CONTINUE WITH',
  color: AppColors.lightGray,
)
```

**Parameters:**
- `text` (String): Center text (optional)
- `color` (Color): Divider color
- `thickness` (double): Line thickness
- `indent` (double): Left spacing
- `endIndent` (double): Right spacing

**Features:**
- Centered text with dividers on sides
- Customizable styling
- Easy to use in login flows

---

## Color Palette Usage

```dart
// Brand Colors
AppColors.primary          // #1FD655 - Main brand green
AppColors.primaryDark      // #17AF47 - Darker green
AppColors.primaryLight     // #D4F3E0 - Light green background

// Neutral Colors
AppColors.white            // #FFFFFF
AppColors.black            // #000000
AppColors.gray             // #808080
AppColors.lightGray        // #EEEEEE
AppColors.veryLightGray    // #FAFAFA

// Semantic Colors
AppColors.error            // #E53935 - Red
AppColors.success          // #43A047 - Green
AppColors.warning          // #FB8C00 - Orange
AppColors.info             // #1E88E5 - Blue

// Text Colors
AppColors.textPrimary      // #1F1F1F
AppColors.textSecondary    // #757575
AppColors.textHint         // #BDBDBD
AppColors.textOnPrimary    // #FFFFFF
```

---

## Typography Usage

```dart
// Display Styles
AppTextStyles.displayLarge   // 32px, Bold
AppTextStyles.displayMedium  // 28px, Bold
AppTextStyles.displaySmall   // 24px, Bold

// Headline Styles
AppTextStyles.headlineLarge  // 20px, Bold
AppTextStyles.headlineMedium // 18px, SemiBold
AppTextStyles.headlineSmall  // 16px, SemiBold

// Title Styles
AppTextStyles.titleLarge     // 16px, SemiBold
AppTextStyles.titleMedium    // 14px, SemiBold
AppTextStyles.titleSmall     // 12px, SemiBold

// Body Styles
AppTextStyles.bodyLarge      // 16px, Regular
AppTextStyles.bodyMedium     // 14px, Regular
AppTextStyles.bodySmall      // 12px, Regular

// Label Styles
AppTextStyles.labelLarge     // 14px, SemiBold
AppTextStyles.labelMedium    // 12px, SemiBold
AppTextStyles.labelSmall     // 11px, SemiBold
```

**Custom Text Styling:**
```dart
Text(
  'Custom Text',
  style: AppTextStyles.bodyMedium.copyWith(
    color: AppColors.primary,
    fontWeight: FontWeight.w700,
  ),
)
```

---

## Spacing and Layout

```dart
// Spacing Constants
AppTheme.spacingXxs   // 4px
AppTheme.spacingXs    // 8px
AppTheme.spacingS     // 12px
AppTheme.spacingM     // 16px
AppTheme.spacingL     // 24px
AppTheme.spacingXl    // 32px
AppTheme.spacingXxl   // 48px

// Border Radius
AppTheme.radiusXs     // 4px
AppTheme.radiusS      // 8px
AppTheme.radiusM      // 12px
AppTheme.radiusL      // 16px
AppTheme.radiusXl     // 20px
AppTheme.radiusRound  // 999px (circular)

// Animation Durations
AppTheme.durationFast      // 200ms
AppTheme.durationNormal    // 300ms
AppTheme.durationSlow      // 500ms
AppTheme.durationVerySlow  // 1000ms
```

---

## Complete Form Example

```dart
class MyLoginForm extends StatefulWidget {
  const MyLoginForm({Key? key}) : super(key: key);

  @override
  State<MyLoginForm> createState() => _MyLoginFormState();
}

class _MyLoginFormState extends State<MyLoginForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          PrimaryTextField(
            label: 'Email',
            controller: _emailController,
            validator: (value) {
              if (value?.isEmpty ?? true) return 'Email required';
              return null;
            },
          ),
          const SizedBox(height: AppTheme.spacingL),
          PrimaryTextField(
            label: 'Password',
            controller: _passwordController,
            obscureText: true,
            validator: (value) {
              if ((value?.length ?? 0) < 6) return 'Min 6 chars';
              return null;
            },
          ),
          const SizedBox(height: AppTheme.spacingXl),
          PrimaryButton(
            label: 'Login',
            isLoading: _isLoading,
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                setState(() => _isLoading = true);
                // Handle login
              }
            },
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
```

---

## Animation Patterns

### Button Press Animation
```dart
GestureDetector(
  onTapDown: (_) => controller.forward(),
  onTapUp: (_) => controller.reverse(),
  onTapCancel: () => controller.reverse(),
  child: ScaleTransition(
    scale: animation,
    child: Container(),
  ),
)
```

### Fade and Slide Entry
```dart
FadeTransition(
  opacity: fadeAnimation,
  child: SlideTransition(
    position: slideAnimation,
    child: Widget(),
  ),
)
```

### Focus Animation
```dart
AnimatedBuilder(
  animation: focusAnimation,
  builder: (context, child) {
    return TextFormField(
      decoration: InputDecoration(
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: focusColorAnimation.value ?? AppColors.primary,
          ),
        ),
      ),
    );
  },
)
```
