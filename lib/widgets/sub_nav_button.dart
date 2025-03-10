import 'package:flutter/material.dart';

class SubNavButton extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;

  const SubNavButton({
    super.key,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        backgroundColor: Color.fromRGBO(112, 97, 91, 0.4),
        foregroundColor: Colors.white,
      ),
      child: Text(title),
    );
  }
}
