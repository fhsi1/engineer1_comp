import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ContactFormField extends StatelessWidget {
  final String labelText;
  final int? minLines;
  final int? maxLines;

  const ContactFormField({
    super.key,
    required this.labelText,
    this.minLines,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: TextInputType.multiline,
      cursorColor: Color(0xFF7E7E7E),
      cursorHeight: 16,
      style: GoogleFonts.notoSans(
        color: Color(0xFF7E7E7E),
        fontSize: 16,
      ),
      minLines: minLines ?? 1,
      maxLines: minLines ?? 1,
      decoration: InputDecoration(
        labelText: labelText,
        labelStyle: GoogleFonts.notoSans(
          color: Color(0xFF7E7E7E),
          fontSize: 16,
        ),
        hoverColor: Colors.transparent,
        floatingLabelBehavior: FloatingLabelBehavior.never,
        alignLabelWithHint: true,
        filled: true,
        fillColor: Color(0xFFFAFAFA),
        contentPadding: EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 20,
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Color(0xFFF1F1F1),
            width: 2.0,
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(0.0)),
          borderSide: BorderSide(
            color: Color(0xFFF1F1F1),
            width: 2.0,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Color(0xFFF1F1F1),
            width: 2.0,
          ),
          borderRadius: BorderRadius.circular(0.0),
        ),
      ),
    );
  }
}
