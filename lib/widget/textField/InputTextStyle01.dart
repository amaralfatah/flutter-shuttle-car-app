import 'package:flutter/material.dart';

class InputTextStyle1 extends StatelessWidget {
  const InputTextStyle1({
    Key? key,
    required this.hintText,
    required this.icons,
  }) : super(key: key);

  final IconData icons;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 0, left: 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 5),
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(icons),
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
          ),
        ],
      ),
    );
  }
}
