import 'package:flutter/material.dart';

/// A reusable button widget that handles disabled state and displays
/// an optional loading indicator.  The look and feel of the button
/// is controlled by the app's `ElevatedButtonThemeData` defined in
/// the global `ThemeData` (see `main.dart`).  Passing `isLoading = true`
/// disables the button and replaces the label with a small progress
/// indicator.
class CustomButton extends StatelessWidget {
  /// The text displayed on the button.
  final String text;

  /// Callback invoked when the button is pressed.  It is ignored if
  /// [isLoading] is true.
  final VoidCallback onPressed;

  /// Whether to show a loading indicator instead of the label and to
  /// disable the button.
  final bool isLoading;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        child: isLoading
            ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    Theme.of(context).colorScheme.onPrimary,
                  ),
                ),
              )
            : Text(text),
      ),
    );
  }
}