import 'package:flutter/material.dart';
import 'package:shuttle_car/core/constants/colors.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.onPress,
    required this.text,
    this.color = AppColors.primary,
    this.height = 50.0,
    this.textStyle,
  });

  final VoidCallback onPress;
  final String text;
  final Color color;
  final double height;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: ElevatedButton(
        onPressed: onPress,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
        ),
        child: Text(
          text,
          style: textStyle ??
              const TextStyle(
                fontSize: 18.0,
                color: Colors.white,
              ),
        ),
      ),
    );
  }
}
