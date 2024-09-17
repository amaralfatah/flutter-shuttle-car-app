import 'package:flutter/material.dart';

class AllReadyAccountChek extends StatelessWidget {
  const AllReadyAccountChek({Key? key, this.login = true, required this.press})
      : super(key: key);

  final bool login;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Text(
          login ? " Belum punya akun ? " : "Sudah punya akun ?",
          style: const TextStyle(color: Colors.black),
        ),
        GestureDetector(
          onTap: press,
          child: Text(
            login ? "Daftar disini" : "Masuk disini",
            style: const TextStyle(
                color: Colors.blue, fontWeight: FontWeight.bold),
          ),
        )
      ],
    );
  }
}
