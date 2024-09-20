import 'package:flutter/material.dart';

class ButtonStyle02 extends StatelessWidget {
  const ButtonStyle02({
    super.key,
    required this.onPress,
    required this.text,
    required this.icon,
  });

  final VoidCallback onPress;
  final String text;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPress,
      child: Container(
        margin: const EdgeInsets.only(left: 17, right: 17, top: 15),
        padding: const EdgeInsets.only(left: 15),
        height: 50,
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(5),
            topRight: Radius.circular(5),
            bottomLeft: Radius.circular(5),
            bottomRight: Radius.circular(5),
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: Colors.blue,
            ),
            const SizedBox(
              width: 10,
            ),
            Text(
              text,
              // style: GoogleFonts(
              //   color: black,
              //   fontWeight: FontWeight.bold,
              // ),
            ),
            const Spacer(),
            Container(
              margin: const EdgeInsets.only(right: 25),
              child: const Icon(
                Icons.arrow_forward_ios_outlined,
                color: Colors.blue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
