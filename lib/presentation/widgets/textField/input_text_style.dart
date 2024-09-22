import 'package:flutter/material.dart';

class InputTextStyle extends StatelessWidget {
  const InputTextStyle({
    Key? key,
    required this.hintText,
    required this.icon,
  }) : super(key: key);

  final IconData icon;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0), // Padding luar
      child: TextField(
        decoration: InputDecoration(
          prefixIcon: Icon(icon), // Ikon di sebelah kiri
          border: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(5.0)),
          ),
          hintText: hintText,
          focusedBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(5.0)),
            borderSide:
                BorderSide(color: Colors.blue), // Warna border saat fokus
          ),
        ),
      ),
    );
  }
}
