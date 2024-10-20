import 'package:flutter/material.dart';
import 'package:shuttle_car/core/components/primary_button.dart';

void showAlertDialogMessage(BuildContext context, String message) {
  // const SizedBox(height: 10.0);
  Widget okButton = PrimaryButton(
    onPress: () {
      Navigator.of(context).pop();
    },
    text: 'Baik',
  );

  AlertDialog alert = AlertDialog(
    // title: Text(title),
    content: Text(
      message,
      style: const TextStyle(
        fontWeight: FontWeight.w600,
      ),
    ),
    actions: [
      okButton,
    ],
  );

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return alert;
    },
  );
}
