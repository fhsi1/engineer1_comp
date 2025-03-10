import 'package:flutter/material.dart';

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
      minLines: minLines ?? 1,
      maxLines: minLines ?? 1,
      decoration: InputDecoration(
        labelText: labelText,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(4.0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(16.0),
        ),
      ),
    );
  }
}
