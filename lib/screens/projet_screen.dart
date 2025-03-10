import 'package:flutter/material.dart';

class ProjetScreen extends StatelessWidget {
  const ProjetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: 20,
          right: 20,
          child: IconButton(
            color: Color.fromRGBO(112, 97, 91, 0.4),
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(
              Icons.close_rounded,
              size: 30,
            ),
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: 200.0,
            vertical: 40.0,
          ),
          child: Column(
            spacing: 32.0,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Projects',
                style: TextStyle(
                  decoration: TextDecoration.none,
                  color: Color(0xFFE90C66),
                  fontWeight: FontWeight.bold,
                  fontSize: 28.0,
                ),
              ),
              Container(
                height: 600.0,
                decoration: BoxDecoration(
                  // color: Colors.white,
                  border: Border.all(
                    width: 1.0,
                    color: Colors.grey.shade100,
                  ),
                  borderRadius: BorderRadius.circular(36.0),
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}
