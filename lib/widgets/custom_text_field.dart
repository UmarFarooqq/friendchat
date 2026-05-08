import 'package:flutter/material.dart';

/// A reusable text field widget that applies consistent styling
/// across the application.  The widget uses the app's global
/// `InputDecorationTheme` so you don't need to specify styling for
/// each instance.  It includes basic validation to ensure the field
/// isn't empty.
class CustomTextField extends StatelessWidget {
  /// Controller for reading and modifying the text.
  final TextEditingController controller;

  /// Label displayed above the input.  This is also used in the
  /// validation error message.
  final String label;

  /// Whether to obscure the text (useful for passwords).
  final bool obscureText;

  /// The keyboard type to use for this field.
  final TextInputType keyboardType;

  /// Optional prefix icon shown inside the field.
  final Widget? prefixIcon;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.label,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: prefixIcon,
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter $label';
        }
        return null;
      },
    );
  }
}