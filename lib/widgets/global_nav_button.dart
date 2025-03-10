import 'package:flutter/material.dart';

class GlobalNavButton extends StatelessWidget {
  final String title;
  final GestureTapCallback onTap;

  const GlobalNavButton({
    super.key,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            height: 100,
            width: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(32.0),
              // color: Colors.grey.shade100,
              gradient: LinearGradient(
                colors: [
                  Colors.white,
                  Colors.deepPurple.shade400.withAlpha(220),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(50),
                  offset: Offset(0, 4),
                  blurRadius: 4,
                ),
              ],
            ),
          ),
          SizedBox(height: 8.0),
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.black.withAlpha(180),
            ),
          ),
        ],
      ),
    );
  }
}
