import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/login_screen.dart';

/// Entry point of the application.  Initializes Firebase before
/// bootstrapping the widget tree.  Using `WidgetsFlutterBinding`
/// ensures that Flutter services are available before the call to
/// `Firebase.initializeApp()`.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

/// Root widget of the application.  Defines the global theme and
/// sets the first screen to [LoginScreen].  The theme uses
/// `ColorScheme.fromSeed` to generate a consistent palette, and
/// configures component themes for buttons and text fields.  See
/// [Component Themes and Their Importance] from the freeCodeCamp
/// handbook for details on how component themes centralize styling
/// for Material widgets【106991161674664†L298-L344】.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final baseColor = Colors.blue;
    return MaterialApp(
      title: 'FriendChat',
      theme: ThemeData(
        // Generate a color scheme from a seed for consistent
        // primary/secondary colors.
        colorScheme: ColorScheme.fromSeed(seedColor: baseColor),
        useMaterial3: true,
        // Centralize button styling.  Disabled buttons use a grey
        // background; enabled buttons use the primary color.  Padding
        // and shape are configured once here instead of per button.
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ButtonStyle(
            backgroundColor: MaterialStateProperty.resolveWith((states) {
              if (states.contains(MaterialState.disabled)) {
                return Colors.grey.shade400;
              }
                return baseColor;
            }),
            foregroundColor: MaterialStateProperty.all(Colors.white),
            padding: MaterialStateProperty.all(
              const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
            ),
            shape: MaterialStateProperty.all(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        // Centralize text field styling.  A light fill color and rounded
        // borders provide a modern look【106991161674664†L298-L344】.
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.grey.shade100,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

