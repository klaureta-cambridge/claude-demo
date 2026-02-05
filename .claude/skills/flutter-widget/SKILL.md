---
name: flutter-widget
description: |
  Flutter/Dart widget creation and refactoring patterns using Dart 3.10+ best practices. Automatically used when: (1) Creating new Flutter widgets, (2) Refactoring existing widgets, (3) Implementing stateful or stateless widgets, (4) Using dot shorthands for cleaner code, or (5) Optimizing widget performance.
---

# Dart 3.10+ Dot Shorthand Syntax

**Always use dot shorthands when the type is clear from context.** This reduces boilerplate and improves readability.

## Examples

```dart
// ✅ GOOD - Use dot shorthand
EdgeInsets padding = .all(16.0);
BorderRadius radius = .circular(8.0);
Color textColor = .blue;
MainAxisAlignment alignment = .center;
CrossAxisAlignment crossAlignment = .start;
Status status = .loading;

// ❌ BAD - Don't repeat the type
EdgeInsets padding = EdgeInsets.all(16.0);
BorderRadius radius = BorderRadius.circular(8.0);
Color textColor = Colors.blue;
```

## Common Widget Patterns

```dart
// Constructors
Container(
  padding: .all(16.0),                    // EdgeInsets.all
  margin: .symmetric(horizontal: 20.0),   // EdgeInsets.symmetric
  decoration: BoxDecoration(
    borderRadius: .circular(12.0),        // BorderRadius.circular
    color: .white,                        // Colors.white
  ),
)

// Alignment
Align(
  alignment: .center,                     // Alignment.center
  child: Text('Hello'),
)

// Lists
List<Widget> children = .empty(growable: true);  // List.empty
List<int> numbers = .filled(5, 0);               // List.filled

// Switch expressions
Color getColor(Status status) => switch (status) {
  .idle => .grey,
  .loading => .blue,
  .success => .green,
  .error => .red,
};
```

# Widget Structure Best Practices

## Stateless Widget Template

```dart
/// Brief description of what this widget does.
///
/// More detailed explanation if needed, including usage examples.
class MyWidget extends StatelessWidget {
  /// Creates a [MyWidget].
  const MyWidget({
    super.key,
    required this.title,
    this.subtitle,
    this.onTap,
  });

  /// The main title text.
  final String title;

  /// Optional subtitle text.
  final String? subtitle;

  /// Callback when the widget is tapped.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: .all(16.0),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text(title),
            if (subtitle != null) Text(subtitle!),
          ],
        ),
      ),
    );
  }
}
```

## Stateful Widget Template

```dart
/// Brief description of what this widget does.
class MyStatefulWidget extends StatefulWidget {
  /// Creates a [MyStatefulWidget].
  const MyStatefulWidget({
    super.key,
    required this.initialValue,
  });

  final String initialValue;

  @override
  State<MyStatefulWidget> createState() => _MyStatefulWidgetState();
}

class _MyStatefulWidgetState extends State<MyStatefulWidget> {
  late String _value;

  @override
  void initState() {
    super.initState();
    _value = widget.initialValue;
  }

  @override
  void dispose() {
    // Clean up resources
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Text(_value),
    );
  }
}
```

# Performance Optimizations

## 1. Use const Constructors Aggressively

```dart
// ✅ GOOD - const prevents unnecessary rebuilds
const Text('Hello')
const SizedBox(height: 16.0)
const Icon(.check, color: .green)

// ❌ BAD - Non-const when possible
Text('Hello')
SizedBox(height: 16.0)
```

## 2. Extract Static Widgets

```dart
// ✅ GOOD - Extract widgets that don't change
class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  static const _header = Text('Fixed Header');

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _header,  // Reuses same instance
        Text('Dynamic: ${DateTime.now()}'),
      ],
    );
  }
}
```

## 3. Avoid Rebuilds with Keys

```dart
// ✅ GOOD - Use keys for list items
ListView.builder(
  itemBuilder: (context, index) {
    return ListTile(
      key: ValueKey(items[index].id),  // Helps Flutter identify items
      title: Text(items[index].name),
    );
  },
)
```

## 4. Split Widgets to Control Rebuild Scope

```dart
// ✅ GOOD - Only _Counter rebuilds when count changes
class MyWidget extends StatefulWidget {
  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text('Static Header'),  // Never rebuilds
        _Counter(count: _count),      // Only this rebuilds
      ],
    );
  }
}

class _Counter extends StatelessWidget {
  const _Counter({required this.count});
  final int count;

  @override
  Widget build(BuildContext context) => Text('$count');
}
```

# Code Organization Patterns

## Parameter Ordering

1. `Key` (always first via `super.key`)
2. Required parameters
3. Optional parameters
4. Callbacks (usually last)

```dart
class MyButton extends StatelessWidget {
  const MyButton({
    super.key,              // 1. Key
    required this.label,    // 2. Required
    this.icon,              // 3. Optional
    this.color,             // 3. Optional
    this.onPressed,         // 4. Callbacks
  });

  final String label;
  final IconData? icon;
  final Color? color;
  final VoidCallback? onPressed;
}
```

## Widget Composition Over Inheritance

```dart
// ✅ GOOD - Compose smaller widgets
class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key, required this.user});
  final User user;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          _ProfileHeader(user: user),
          _ProfileStats(user: user),
          _ProfileActions(user: user),
        ],
      ),
    );
  }
}

// ❌ BAD - Monolithic widget with everything in build
class ProfileCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          // 100+ lines of widget code...
        ],
      ),
    );
  }
}
```

## File Organization

- One widget per file (for public widgets)
- Private helper widgets can stay in same file
- File name matches widget name in snake_case: `my_custom_button.dart` for `MyCustomButton`

# Common Patterns

## Conditional Rendering

```dart
// ✅ GOOD - Use collection if/for
Column(
  children: [
    const Text('Always visible'),
    if (showExtra) const Text('Conditional'),
    if (isLoading)
      const CircularProgressIndicator()
    else
      const Text('Loaded'),
    for (var item in items)
      Text(item),
  ],
)

// ❌ BAD - Ternary for multiple widgets
Column(
  children: [
    showExtra ? const Text('Conditional') : const SizedBox.shrink(),
  ],
)
```

## Theme Access

```dart
// ✅ GOOD - Use theme for colors and text styles
Text(
  'Hello',
  style: Theme.of(context).textTheme.headlineMedium,
)

Container(
  color: Theme.of(context).colorScheme.primary,
)

// ❌ BAD - Hard-coded colors and styles
Text(
  'Hello',
  style: .only(fontSize: 24, fontWeight: .bold),  // TextStyle.only, FontWeight.bold
)

Container(color: .blue)
```

## Responsive Sizing

```dart
// ✅ GOOD - Use MediaQuery for responsive layouts
final screenWidth = MediaQuery.of(context).size.width;
final isTablet = screenWidth > 600;

Container(
  width: isTablet ? 400 : double.infinity,
  padding: .all(isTablet ? 24.0 : 16.0),
)

// Or use LayoutBuilder for widget-relative sizing
LayoutBuilder(
  builder: (context, constraints) {
    return Container(
      width: constraints.maxWidth * 0.8,
    );
  },
)
```

# Testing Considerations

When creating widgets, keep them testable:

```dart
// ✅ GOOD - Testable widget with clear dependencies
class UserProfile extends StatelessWidget {
  const UserProfile({
    super.key,
    required this.user,
    required this.onEdit,
  });

  final User user;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(user.name),
        ElevatedButton(
          onPressed: onEdit,
          child: const Text('Edit'),
        ),
      ],
    );
  }
}

// Test
testWidgets('shows user name', (tester) async {
  await tester.pumpWidget(
    MaterialApp(
      home: UserProfile(
        user: User(name: 'John'),
        onEdit: () {},
      ),
    ),
  );

  expect(find.text('John'), findsOneWidget);
});
```

# Checklist for Widget Creation/Refactoring

- [ ] Use `const` constructors wherever possible
- [ ] Apply dot shorthands for all static members (EdgeInsets, Colors, Alignment, etc.)
- [ ] Document public widgets with doc comments
- [ ] Order parameters: key → required → optional → callbacks
- [ ] Extract complex build methods into smaller widget methods or separate widgets
- [ ] Use theme values instead of hard-coded colors/styles
- [ ] Add keys to list items for performance
- [ ] Make widgets testable with clear dependencies
- [ ] Keep widget files focused (one public widget per file)
- [ ] Use collection if/for for conditional rendering

# References

Learn more about Dart 3.10 dot shorthands:
- [Official Dart Documentation - Dot Shorthands](https://dart.dev/language/dot-shorthands)
- [Medium: Dart 3.10's Dot Shorthand Deep Dive](https://medium.com/@AlexCodeX/dart-3-10s-dot-shorthand-a-deep-dive-into-cleaner-static-access-03763f97cbc2)
- [Flutter 3.38.1 & Dart 3.10 Guide](https://medium.com/@prathamesh.dev004/flutter-3-38-1-dart-3-10-shorthands-that-make-your-code-cleaner-ad9c0987ca02)
