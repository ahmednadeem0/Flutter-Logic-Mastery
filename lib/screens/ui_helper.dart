import 'package:flutter/material.dart';

class UiHelper {
  static Widget customTextField({
    required TextEditingController controller,
    required String hint,
  }) {
    return TextField(
      controller: controller,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.white54),
        border: OutlineInputBorder(),
      ),
    );
  }

  static Widget customButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(onPressed: onPressed, child: Text(text));
  }

  static Color primery = Color(0xff0e101f);
}
