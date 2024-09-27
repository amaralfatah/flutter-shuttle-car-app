import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    required this.hintText,
    required this.icon,
    this.isPassword = false,
    required this.controller, // Added controller as a required parameter
  });

  final String hintText;
  final IconData icon;
  final bool isPassword;
  final TextEditingController controller; // Added controller

  @override
  _CustomTextFieldState createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscureText = true; // Initial obscure state for password field

  @override
  void initState() {
    super.initState();
    if (!widget.isPassword) {
      _obscureText = false; // Non-password fields should not obscure text
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: TextField(
        controller: widget.controller, // Use the provided controller
        obscureText: _obscureText, // Toggles based on password visibility
        decoration: InputDecoration(
          prefixIcon: Icon(widget.icon), // Left-side icon
          suffixIcon: widget.isPassword
              ? IconButton(
                  icon: Icon(
                    _obscureText ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText; // Toggle visibility
                    });
                  },
                )
              : null, // Only show eye icon if it's a password field
          border: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(5.0)),
          ),
          hintText: widget.hintText,
          focusedBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(5.0)),
            borderSide: BorderSide(color: Colors.blue),
          ),
        ),
      ),
    );
  }
}
