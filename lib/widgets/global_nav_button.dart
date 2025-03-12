import 'package:flutter/material.dart';

class GlobalNavButton extends StatelessWidget {
  final String title;
  final IconData? icon;
  final GestureTapCallback onTap;

  const GlobalNavButton({
    super.key,
    required this.title,
    required this.onTap,
    this.icon,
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
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.003)
              ..rotateX(0.08)
              ..rotateY(0.06),
            transformAlignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(32.0),
              gradient: LinearGradient(
                colors: [
                  Colors.deepPurple.shade200,
                  Colors.deepPurple.shade600,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.deepPurple.shade800.withAlpha(100),
                  offset: Offset(6, 8),
                  blurRadius: 12,
                ),
                BoxShadow(
                  color: Colors.white.withAlpha(100),
                  offset: Offset(-5, -5),
                  blurRadius: 10,
                ),
              ],
              border: Border.all(
                color: Colors.deepPurple.shade300.withAlpha(100),
                width: 2,
              ),
            ),
            child: Transform(
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.003)
                ..rotateX(0.08)
                ..rotateY(0.06),
              alignment: Alignment.center,
              child: Icon(
                icon, // 아이콘 예시 (원하는 아이콘으로 변경 가능)
                size: 60,
                color: Colors.white,
                shadows: [
                  BoxShadow(
                    color: Colors.black.withAlpha(100),
                    offset: Offset(2, 2),
                    blurRadius: 4,
                  ),
                ],
              ),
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
