# EatSmart - Animation Reference Guide

## Overview

EatSmart features smooth, purposeful animations that enhance user experience without being distracting. This guide documents all animations in the application.

## Animation Framework

### Core Animation Setup Pattern

Every animated component uses this pattern:

```dart
class MyAnimatedWidget extends StatefulWidget {
  const MyAnimatedWidget({Key? key}) : super(key: key);

  @override
  State<MyAnimatedWidget> createState() => _MyAnimatedWidgetState();
}

class _MyAnimatedWidgetState extends State<MyAnimatedWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    
    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _animation,
      child: const Text('Animated Content'),
    );
  }
}
```

## 1. Splash Screen Animations

### Logo Animation
**Type**: Fade + Scale
**Duration**: 500ms (durationSlow)
**Curve**: Curves.easeInOut
**Effect**: Logo fades in while scaling from 50% to 100%

```dart
FadeTransition(
  opacity: _fadeAnimation,
  child: ScaleTransition(
    scale: _scaleAnimation,
    child: const AppLogo(size: 100),
  ),
)
```

**Timeline**:
```
0ms   ┌─ Opacity: 0, Scale: 0.5
      │
250ms ┤ Opacity: 0.5, Scale: 0.75
      │
500ms └─ Opacity: 1.0, Scale: 1.0 (Complete)
```

### Text Content Animation
**Type**: Slide + Fade
**Duration**: 500ms (durationSlow)
**Curve**: Curves.easeOutCubic
**Effect**: Title and description slide up while fading in

```dart
SlideTransition(
  position: _slideAnimation,
  child: Column(
    children: [
      Text('EatSmart'),
      Text('Your Personal Nutrition Guide'),
      Text('Make smarter food choices...'),
    ],
  ),
)
```

**Offset Animation**:
```
From: Offset(0, 0.3)  // 30% down
To:   Offset(0, 0)    // Original position
```

### Button Animation
**Type**: Scale (delayed)
**Duration**: 200ms (durationFast)
**Curve**: Curves.easeOutBack
**Effect**: Button scales in with bounce effect, starting at 0.8 scale

```dart
ScaleTransition(
  scale: Tween<double>(begin: 0.8, end: 1.0).animate(
    CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.3, 1.0, curve: Curves.easeOutBack),
    ),
  ),
  child: PrimaryButton(label: 'Get Started'),
)
```

**Timing Breakdown**:
```
0ms   ┌─ Scale: 0.8 (Hidden)
      │
150ms ┤ Scale: 0.8 (Still waiting - interval starts at 30%)
      │
250ms ┤ Scale: 0.9 (Animating)
      │
350ms └─ Scale: 1.0 (Complete)
```

## 2. Login Screen Animations

### Screen Entrance
**Type**: Fade + Slide
**Duration**: 300ms (durationNormal)
**Curve**: Curves.easeInOut / Curves.easeOutCubic
**Effect**: Entire form fades in and slides up

```dart
FadeTransition(
  opacity: _fadeAnimation,
  child: SlideTransition(
    position: _slideAnimation,
    child: Form(key: _formKey, child: /* form content */),
  ),
)
```

### Text Field Focus Animation
**Type**: Border Color Change
**Duration**: 300ms (durationNormal)
**Curve**: Curves.easeInOut
**Effect**: Border color animates from gray to green when focused

```dart
AnimatedBuilder(
  animation: _borderColorAnimation,
  builder: (context, child) {
    return TextFormField(
      focusNode: _focusNode,
      decoration: InputDecoration(
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: _borderColorAnimation.value ?? AppColors.primary,
            width: 2,
          ),
        ),
      ),
    );
  },
)
```

**Color Transition**:
```
Not Focused  ─────────────→  Focused
#EEEEEE (gray)               #1FD655 (green)
Unfocused Border             Focused Border (2px)
```

### Button Press Animation
**Type**: Scale
**Duration**: 200ms (durationFast)
**Curve**: Curves.easeInOut
**Effect**: Button scales to 95% when pressed, returns to 100% on release

```dart
GestureDetector(
  onTapDown: (_) => _controller.forward(),
  onTapUp: (_) => _controller.reverse(),
  onTapCancel: () => _controller.reverse(),
  child: ScaleTransition(
    scale: Tween<double>(begin: 1.0, end: 0.95).animate(_controller),
    child: PrimaryButton(...),
  ),
)
```

**Scale Timeline**:
```
Initial State
  Button Scale: 1.0 (100%)
  
On Tap Down
  Button Scale: → 0.95 (95%) [200ms]
  
On Tap Up
  Button Scale: → 1.0 (100%) [200ms]
```

### Loading State Animation
**Type**: Rotation (built-in CircularProgressIndicator)
**Duration**: Continuous
**Effect**: Spinning progress indicator in button

```dart
isLoading 
  ? SizedBox(
      height: 24,
      width: 24,
      child: CircularProgressIndicator(
        strokeWidth: 2,
        valueColor: AlwaysStoppedAnimation<Color>(color),
      ),
    )
  : Text(label)
```

## 3. Dashboard Screen Animations

### Screen Entrance
**Type**: Fade + Slide
**Duration**: 300ms (durationNormal)
**Curve**: Curves.easeInOut / Curves.easeOutCubic
**Effect**: Content fades in and slides up from bottom

```dart
FadeTransition(
  opacity: _fadeAnimation,
  child: SlideTransition(
    position: _slideAnimation,
    child: /* dashboard content */,
  ),
)
```

### Success Icon
**Type**: Static
**Effect**: Green checkmark icon with success state styling

```dart
Icon(
  Icons.check_circle_outline,
  size: 64,
  color: AppColors.primary,
)
```

### Logout Button
**Type**: Scale
**Duration**: 200ms (durationFast)
**Curve**: Curves.easeInOut
**Effect**: Same press animation as login button

## 4. Component Animations

### PrimaryButton Press
**Type**: Scale
**Duration**: 200ms
**Scale Range**: 1.0 → 0.95 → 1.0

**State Flow**:
```
Normal State → Pressed → Released
   1.0    →   0.95  →   1.0
```

### PrimaryTextField Focus
**Type**: Border Color + Elevation
**Duration**: 300ms
**Color Change**: Gray → Green
**Elevation**: 0 → 4

### SocialButton Press
**Type**: Scale
**Duration**: 200ms
**Scale Range**: 1.0 → 0.95 → 1.0

### AppLogo
**Type**: Fade + Scale
**Duration**: 500ms
**Fade Range**: 0 → 1
**Scale Range**: 0.5 → 1.0

## 5. Transition Animations

### Screen-to-Screen Navigation
**Type**: Fade
**Duration**: 300ms (durationNormal)
**Effect**: Current screen fades out while new screen fades in

```dart
PageRouteBuilder(
  pageBuilder: (context, animation, secondaryAnimation) => page,
  transitionsBuilder: (context, animation, secondaryAnimation, child) {
    return FadeTransition(opacity: animation, child: child);
  },
  transitionDuration: const Duration(milliseconds: 300),
)
```

**Navigation Flow**:
```
Splash Screen
   │ (Fade animation 300ms)
   ↓
Login Screen
   │ (Fade animation 300ms)
   ↓
Dashboard Screen
   │ (Fade animation 300ms)
   ↓
Login Screen (after logout)
```

## Animation Curves Reference

### Curves.easeInOut
- **Speed**: Slow → Fast → Slow
- **Usage**: General-purpose transitions, focus changes
- **Visual**: Smooth, natural motion

### Curves.easeOutCubic
- **Speed**: Fast → Slower
- **Usage**: Entrance animations, content slide-in
- **Visual**: Energetic entry with smooth exit

### Curves.easeOutBack
- **Speed**: Very fast → Slight overshoot → Settle
- **Usage**: Bouncy effects (button scale-in)
- **Visual**: Playful, engaging feel

## Performance Considerations

### Best Practices

1. **Dispose Controllers Properly**
```dart
@override
void dispose() {
  _controller.dispose();  // Always!
  super.dispose();
}
```

2. **Use const Constructors**
```dart
// Good - prevents rebuilds
const AppLogo(size: 100)

// Avoid - triggers rebuild
AppLogo(size: 100)
```

3. **Limit Simultaneous Animations**
```dart
// Good - single controller
SingleTickerProviderStateMixin

// Multiple animations - use:
TickerProviderStateMixin // Max 3-4 animations
```

4. **Use AnimatedBuilder for Efficiency**
```dart
// Good - only rebuilds animated child
AnimatedBuilder(
  animation: _animation,
  builder: (context, child) => Transform.scale(...),
)

// Avoid - rebuilds entire widget
StreamBuilder(
  stream: _controller.status.asStream(),
  builder: (_) => Transform.scale(...),
)
```

## Animation Constants

```dart
// Duration Constants (AppTheme)
durationFast       = 200ms   // Button interactions
durationNormal     = 300ms   // Screen transitions, focus
durationSlow       = 500ms   // Entrance animations
durationVerySlow   = 1000ms  // Splash effects

// Common Scale Values
Scale Normal       = 1.0     (100%)
Scale Pressed      = 0.95    (95%)
Scale Entry        = 0.8     (80% for button entry)
Scale Logo         = 0.5     (50% for logo entry)

// Common Offset Values
Slide Down        = Offset(0, 0.2)   // 20% downward
Slide Up          = Offset(0, -0.2)  // 20% upward
Slide Right       = Offset(0.2, 0)   // 20% rightward
Slide Left        = Offset(-0.2, 0)  // 20% leftward
```

## Creating Custom Animations

### Simple Fade In
```dart
class FadeInWidget extends StatefulWidget {
  final Widget child;
  const FadeInWidget({required this.child});

  @override
  State<FadeInWidget> createState() => _FadeInWidgetState();
}

class _FadeInWidgetState extends State<FadeInWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _controller,
      child: widget.child,
    );
  }
}
```

### Custom Scale Animation
```dart
class PulseAnimation extends StatefulWidget {
  final Widget child;
  const PulseAnimation({required this.child});

  @override
  State<PulseAnimation> createState() => _PulseAnimationState();
}

class _PulseAnimationState extends State<PulseAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    
    _scale = Tween<double>(begin: 1.0, end: 1.1)
        .animate(_controller);
    
    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(scale: _scale, child: widget.child);
  }
}
```

## Debugging Animations

### Slow Down Animations (50% speed)
```bash
flutter run --slowStart --slow-anim
```

### Visual Inspector
```dart
// Add debug paint to see rebuild areas
debugPaintBeginFrameBoundaries = true;
debugRepaintRainbowEnabled = true;
```

### Check Frame Rate
```bash
flutter run --profile
# Then check "Raster time" in DevTools
```

## Common Animation Issues

### Animation Not Triggering
**Problem**: Animation controller created but `forward()` not called
**Solution**: Call `_controller.forward()` in `initState()`

### Jittery Animation
**Problem**: Using `setState()` in animation callback
**Solution**: Use `AnimatedBuilder` or `AnimationBuilder` instead

### Memory Leak
**Problem**: AnimationController not disposed
**Solution**: Always call `_controller.dispose()` in `dispose()`

### Performance Drop
**Problem**: Too many simultaneous animations
**Solution**: Limit to 3-4 animations, use `SingleTickerProviderStateMixin`

## Animation Testing

```dart
testWidgets('Splash logo animates on load', (WidgetTester tester) async {
  await tester.pumpWidget(const MaterialApp(home: SplashScreen()));
  
  // Initial state
  expect(find.byType(AppLogo), findsOneWidget);
  
  // Trigger animation
  await tester.pumpAndSettle(const Duration(milliseconds: 600));
  
  // Verify animation completed
  expect(find.byType(AppLogo), findsOneWidget);
});

testWidgets('Button scales on press', (WidgetTester tester) async {
  await tester.pumpWidget(MaterialApp(
    home: Scaffold(
      body: PrimaryButton(
        label: 'Test',
        onPressed: () {},
      ),
    ),
  ));
  
  // Tap button
  await tester.tap(find.byType(PrimaryButton));
  await tester.pump(const Duration(milliseconds: 100)); // Mid-animation
  
  // Verify scale animation in progress
  // Check transform matrix of button
  
  await tester.pumpAndSettle(); // Complete animation
});
```

---

**Animation Principles**:
1. **Purpose**: Every animation should have a reason
2. **Clarity**: Animations should clarify, not confuse
3. **Performance**: Smooth 60fps is essential
4. **Consistency**: Use same curves and durations throughout
5. **Subtlety**: Micro-interactions enhance experience

**Last Updated**: February 2026
