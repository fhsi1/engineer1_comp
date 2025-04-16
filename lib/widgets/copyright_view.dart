import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CopyrightView extends StatelessWidget {
  const CopyrightView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 77.0,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: Color(0xFFE7E7E7),
          ),
        ),
      ),
      child: Center(
        child: Text(
          'Copyright @ 2025 ENGINEER1 | Powered by ENGINEER1',
          style: GoogleFonts.notoSans(
            color: Color(0xFFAEAEAE),
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}
