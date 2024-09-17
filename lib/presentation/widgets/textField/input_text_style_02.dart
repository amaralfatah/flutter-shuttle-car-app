import 'package:flutter/material.dart';

class InputTextStyle2 extends StatelessWidget {
  const InputTextStyle2({
    Key? key,
    required this.hintText,
    required this.isObsecure,
    required this.passwordController,
    required this.validator,
    required this.iconButton,
    required this.icons,
  }) : super(key: key);

  final String hintText;
  final TextEditingController passwordController;
  final bool isObsecure;
  final String? Function(String?)? validator;
  final IconButton iconButton;
  final IconData icons;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 16),
          child: TextFormField(
            obscureText: isObsecure,
            controller: passwordController,
            validator: validator,
            decoration: InputDecoration(
              prefixIcon: Icon(icons),
              suffixIcon: iconButton,
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(5.0)),
                borderSide: BorderSide(
                  color: Colors.blue,
                ),
              ),
              hintText: hintText,
              focusedBorder: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(5.0)),
                borderSide: BorderSide(color: Colors.blue),
              ),
            ),
          ),
        )
      ],
    );
  }
}
