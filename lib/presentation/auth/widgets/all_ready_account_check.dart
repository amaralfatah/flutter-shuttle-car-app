import 'package:flutter/material.dart';

class AccountCheck extends StatelessWidget {
  const AccountCheck({
    Key? key,
    this.isLogin = true,
    required this.onPress,
  }) : super(key: key);

  final bool isLogin;
  final VoidCallback onPress;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          isLogin ? "Belum punya akun?" : "Sudah punya akun?",
          style: const TextStyle(color: Colors.black),
        ),
        const SizedBox(width: 5.0),
        GestureDetector(
          onTap: onPress,
          child: Text(
            isLogin ? "Daftar" : "Masuk",
            style: const TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
