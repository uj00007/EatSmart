# EatSmart Theme Customization Guide

## Overview

The EatSmart theme system is built on Material Design 3 principles with a focus on reusability and consistency. All design tokens (colors, typography, spacing, animations) are centralized for easy maintenance and updates.

## Color System

### Primary Brand Colors
The app uses a vibrant green (#1FD655) as the primary brand color, complemented by supporting colors.

```dart
// To change primary color globally, update in app_colors.dart
static const Color primary = Color(0xFF1FD655);
static const Color primaryDark = Color(0xFF17AF47);
static const Color primaryLight = Color(0xFFD4F3E0);
```

### Implementing Brand Colors

**For Interactive Elements:**
```dart
// Use primary color for buttons and interactive elements
ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: AppColors.primary,
  ),
  child: Text('Action'),
)
```

**For Text:**
```dart
// Use appropriate text colors based on hierarchy
Text(
  'Primary Text',
  style: AppTextStyles.bodyLarge.copyWith(
    color: AppColors.textPrimary,
  ),
)
```

**For Backgrounds:**
```dart
// Use light variants for backgrounds
Container(
  color: AppColors.primaryLight,
  child: Text('Highlighted Content'),
)
```

## Typography System

The typography follows Material Design 3 with carefully calibrated font sizes, weights, and line heights.

### Structure

```
Display Styles (Largest - for prominent headlines)
  ↓
Headline Styles (For section titles)
  ↓
Title Styles (For card titles and labels)
  ↓
Body Styles (For body text)
  ↓
Label Styles (For buttons, badges)
```

### Using Typography

**Page Titles:**
```dart
Text(
  'Welcome Back',
  style: AppTextStyles.displaySmall,
)
```

**Section Headers:**
```dart
Text(
  'Your Meals',
  style: AppTextStyles.headlineLarge,
)
```

**Body Content:**
```dart
Text(
  'This is a longer description of your content. It uses the body text style for better readability.',
  style: AppTextStyles.bodyMedium,
)
```

**Buttons and Labels:**
```dart
Text(
  'Click Me',
  style: AppTextStyles.labelLarge,
)
```

### Customizing Typography

To change typography globally:

1. **Update font file** (if using custom fonts):
```yaml
# In pubspec.yaml
fonts:
  - family: CustomFont
    fonts:
      - asset: assets/fonts/CustomFont-Regular.ttf
      - asset: assets/fonts/CustomFont-Bold.ttf
        weight: 700
```

2. **Update AppTextStyles**:
```dart
// In app_text_styles.dart
static const TextStyle bodyLarge = TextStyle(
  fontSize: 16,
  fontWeight: FontWeight.w400,
  fontFamily: 'CustomFont', // Add this
  letterSpacing: 0.15,
  height: 1.5,
  color: AppColors.textPrimary,
);
```

## Spacing System

EatSmart uses an 8px base unit spacing system for consistency.

```
spacingXxs  = 4px   (half unit)
spacingXs   = 8px   (1 unit)
spacingS    = 12px  (1.5 units)
spacingM    = 16px  (2 units) - Most common
spacingL    = 24px  (3 units)
spacingXl   = 32px  (4 units)
spacingXxl  = 48px  (6 units)
```

### Spacing Best Practices

```dart
// Padding around content
Padding(
  padding: const EdgeInsets.symmetric(
    horizontal: AppTheme.spacingL,
    vertical: AppTheme.spacingM,
  ),
  child: Text('Content'),
)

// Space between elements
SizedBox(height: AppTheme.spacingL)

// Margin on containers
Container(
  margin: const EdgeInsets.all(AppTheme.spacingM),
  child: Text('Contained Content'),
)
```

## Border Radius System

Consistent corner radius for modern appearance.

```
radiusXs    = 4px   (subtle curves)
radiusS     = 8px   (standard)
radiusM     = 12px  (medium - most common)
radiusL     = 16px  (large - buttons)
radiusXl    = 20px  (extra large)
radiusRound = 999px (fully rounded)
```

### Using Border Radius

```dart
// Buttons
BorderRadius.circular(AppTheme.radiusL)

// Cards
BorderRadius.circular(AppTheme.radiusM)

// Input fields
BorderRadius.circular(AppTheme.radiusM)

// Avatar/Profile images
BorderRadius.circular(AppTheme.radiusRound)
```

## Animation System

EatSmart uses consistent animation durations for predictable interactions.

```
durationFast       = 200ms   (quick responses)
durationNormal     = 300ms   (standard transitions)
durationSlow       = 500ms   (entrance animations)
durationVerySlow   = 1000ms  (special effects)
```

### Common Animation Patterns

**Button Press Feedback:**
```dart
AnimationController(duration: AppTheme.durationFast, vsync: this)
```

**Screen Transitions:**
```dart
AnimationController(duration: AppTheme.durationNormal, vsync: this)
```

**Page Entrance:**
```dart
AnimationController(duration: AppTheme.durationSlow, vsync: this)
```

**Splash Screen Logo:**
```dart
AnimationController(duration: AppTheme.durationSlow, vsync: this)
```

## Creating a Custom Theme Variant

### Dark Mode Theme

```dart
// Add to app_theme.dart
static ThemeData get darkTheme {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      primaryContainer: AppColors.primaryDark,
      surface: Color(0xFF1E1E1E),
      // ... other colors
    ),
    // ... rest of theme configuration
  );
}
```

### Custom Color Scheme for Branding

```dart
// Create new color constants
class CustomBrandColors {
  static const Color primary = Color(0xFFFF6B35);  // Orange
  static const Color secondary = Color(0xFF004E89); // Navy
  // ... other colors
}

// Use in components
ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: CustomBrandColors.primary,
  ),
  child: Text('Custom'),
)
```

## Component Styling

### Customizing Button Appearance

**Default Primary Button:**
```dart
PrimaryButton(
  label: 'Standard Button',
  onPressed: () {},
)
```

**Custom Colored Button:**
```dart
PrimaryButton(
  label: 'Custom Color',
  onPressed: () {},
  backgroundColor: AppColors.error,
  foregroundColor: AppColors.white,
)
```

**Large Button:**
```dart
PrimaryButton(
  label: 'Large Button',
  onPressed: () {},
  height: 64,
  width: double.infinity,
)
```

### Customizing Input Fields

**Default Input:**
```dart
PrimaryTextField(
  label: 'Email',
  keyboardType: TextInputType.emailAddress,
)
```

**With Icons:**
```dart
PrimaryTextField(
  label: 'Search',
  prefixIcon: const Icon(Icons.search),
  suffixIcon: const Icon(Icons.clear),
  onSuffixIconTap: () {},
)
```

**Password Field:**
```dart
PrimaryTextField(
  label: 'Password',
  obscureText: true,
  suffixIcon: Icon(
    _isVisible ? Icons.visibility : Icons.visibility_off,
  ),
  onSuffixIconTap: () {
    setState(() => _isVisible = !_isVisible);
  },
)
```

## Responsive Design

The theme system supports responsive layouts:

```dart
Widget build(BuildContext context) {
  final isMobile = MediaQuery.of(context).size.width < 600;
  
  return Padding(
    padding: EdgeInsets.symmetric(
      horizontal: isMobile ? AppTheme.spacingM : AppTheme.spacingL,
    ),
    child: Column(
      children: [],
    ),
  );
}
```

## Semantic Tokens

Use semantic colors for specific purposes:

```dart
// Success state
Container(
  color: AppColors.success,
  child: Text('Success!'),
)

// Error state
Container(
  color: AppColors.error,
  child: Text('Error'),
)

// Warning state
Container(
  color: AppColors.warning,
  child: Text('Warning'),
)

// Info state
Container(
  color: AppColors.info,
  child: Text('Information'),
)
```

## Accessibility Considerations

### Color Contrast
Ensure text has sufficient contrast:
- AA standard: 4.5:1 for normal text, 3:1 for large text
- AAA standard: 7:1 for normal text, 4.5:1 for large text

### Touch Targets
Maintain minimum 48x48dp touch targets:
```dart
SizedBox(
  width: 48,
  height: 48,
  child: IconButton(
    onPressed: () {},
    icon: Icon(Icons.delete),
  ),
)
```

### Text Size
Use readable font sizes:
```dart
// Minimum readable size
Text('Content', style: AppTextStyles.bodyMedium) // 14px
```

## Testing Theme Changes

### Automated Testing
```dart
testWidgets('Button uses correct color', (WidgetTester tester) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.lightTheme,
      home: Scaffold(
        body: PrimaryButton(
          label: 'Test',
          onPressed: () {},
        ),
      ),
    ),
  );

  expect(
    find.byType(ElevatedButton),
    paints(color: AppColors.primary),
  );
});
```

### Manual Testing
1. Update colors in `app_colors.dart`
2. Run `flutter hot reload`
3. Navigate through all screens to verify changes

## Performance Optimization

### Using Const Constructors
```dart
// Good - prevents unnecessary rebuilds
const AppLogo(size: 100)

// Avoid - rebuilds every time
AppLogo(size: 100)
```

### Memoizing Expensive Computations
```dart
class CustomButton extends StatelessWidget {
  const CustomButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Use Theme.of() efficiently
    final theme = Theme.of(context);
    return Container(
      color: theme.primaryColor,
    );
  }
}
```

## Migration Guide

### Updating Existing Themes

If you need to update the entire theme:

1. **Backup current theme**:
```dart
// Save old colors
class LegacyAppColors {
  static const Color primary = Color(0xFFOldColor);
}
```

2. **Update incrementally**:
```dart
// Update one component at a time
// Test before moving to next
```

3. **Verify all screens**:
- Splash Screen
- Login Screen
- Dashboard Screen
- All future screens

## Best Practices Summary

1. **Always use theme constants** - Never hardcode colors or sizes
2. **Maintain consistency** - Use the same styles across similar elements
3. **Document changes** - Update this guide when changing theme
4. **Test responsively** - Verify on multiple screen sizes
5. **Follow Material Design 3** - Maintain modern design standards
6. **Optimize performance** - Use const constructors and efficient rebuilds
7. **Ensure accessibility** - Test color contrast and touch targets
8. **Version control** - Keep track of theme changes in git

## Troubleshooting

### Colors Not Updating
- Run `flutter clean`
- Delete `.dart_tool` folder
- Run `flutter pub get`
- Run `flutter run`

### Animations Janky
- Check `AnimationController` disposal
- Verify frame rate with `flutter run --profile`
- Use `SingleTickerProviderStateMixin` for single animations

### Text Not Appearing Correctly
- Verify font files exist in `assets/fonts/`
- Check `pubspec.yaml` font declarations
- Ensure `fontFamily` is correctly specified in TextStyle

## Additional Resources

- [Material Design 3 Guide](https://m3.material.io/)
- [Flutter Theme Documentation](https://flutter.dev/docs/cookbook/design/themes)
- [Color Accessibility](https://www.w3.org/WAI/WCAG21/Understanding/contrast-minimum.html)
