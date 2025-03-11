import 'package:engineer1_comp/widgets/animated_background.dart';
import 'package:engineer1_comp/widgets/contact_form_field.dart';
import 'package:engineer1_comp/widgets/gnb.dart';
import 'package:engineer1_comp/widgets/kakao_map.dart';
import 'package:flutter/material.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: GNB(),
      body: AnimatedBackground(
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.only(
            top: 108.0,
            bottom: 50.0,
            left: 150.0,
            right: 150.0,
          ),
          child: Container(
            padding: EdgeInsets.all(48.0),
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(120),
              borderRadius: BorderRadius.circular(32.0),
            ),
            child: Column(
              spacing: 24.0,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Contact',
                  style: TextStyle(
                    color: Colors.black54,
                    fontWeight: FontWeight.bold,
                    fontSize: 28.0,
                  ),
                ),
                Expanded(
                  child: Row(
                    spacing: 56.0,
                    children: [
                      Flexible(
                        flex: 1,
                        child: Column(
                          spacing: 24.0,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ContactFormField(
                              labelText: 'NAME',
                            ),
                            ContactFormField(
                              labelText: 'EMAIL',
                            ),
                            ContactFormField(
                              labelText: 'TITLE',
                            ),
                            Expanded(
                              child: ContactFormField(
                                labelText: 'CONTENTS',
                                minLines: 16,
                                // maxLines: null,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Flexible(
                        flex: 1,
                        child: Container(
                          clipBehavior: Clip.hardEdge,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.grey.shade500,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(24.0),
                          ),
                          child: Center(
                            child: KakaoMap(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
