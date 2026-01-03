import 'package:flutter/material.dart';

class Button extends StatelessWidget {
  Button({super.key, required this.name, required this.onPressed});
  VoidCallback? onPressed;
  final String name;

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      color: Colors.yellow[300],
      child: Text(name),
    );
  }
}
