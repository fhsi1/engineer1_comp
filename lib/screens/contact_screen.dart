import 'package:engineer1_comp/widgets/animated_background.dart';
import 'package:engineer1_comp/widgets/contact_form_field.dart';
import 'package:engineer1_comp/widgets/copyright_view.dart';
import 'package:engineer1_comp/widgets/kakao_map.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _showWhiteBackground = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final shouldShowWhiteBackground = _scrollController.offset > 0;
      if (shouldShowWhiteBackground != _showWhiteBackground) {
        setState(() {
          _showWhiteBackground = shouldShowWhiteBackground;
        });
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(100.0),
        child: Container(
          color: _showWhiteBackground ? Colors.white : Colors.transparent,
          child: Center(
            child: GestureDetector(
              onTap: () => context.go('/'),
              child: SvgPicture.asset(
                'assets/image/engineer1_gnb_logo.svg',
                height: 43.0,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      ),
      body: AnimatedBackground(
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: [
              Container(
                height: 971.0,
                width: double.infinity,
                padding: EdgeInsets.only(
                  top: 148.0,
                  bottom: 50.0,
                ),
                child: Container(
                  padding: EdgeInsets.only(left: 114.0, top: 100.0),
                  color: Colors.white.withAlpha(120),
                  child: Row(
                    children: [
                      Column(
                        spacing: 24.0,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.location_pin,
                                color: Color(0xFF424242),
                                size: 30.0,
                              ),
                              SizedBox(width: 30.0),
                              Text(
                                '서울 마포구 와우산로 21길 20-11 4층',
                                style: GoogleFonts.notoSans(
                                    color: Color(0xFF424242), fontSize: 18),
                              ),
                            ],
                          ),
                          SizedBox(height: 30),
                          Row(
                            children: [
                              Icon(
                                Icons.phone,
                                color: Color(0xFF424242),
                                size: 30.0,
                              ),
                              SizedBox(width: 30.0),
                              Text(
                                '000) 000 - 0000',
                                style: GoogleFonts.notoSans(
                                    color: Color(0xFF424242), fontSize: 18),
                              ),
                            ],
                          ),
                          SizedBox(height: 100),
                          Row(
                            spacing: 24.0,
                            children: [
                              SvgPicture.asset(
                                'assets/image/facebook_logo.svg',
                                height: 30,
                              ),
                              SvgPicture.asset(
                                'assets/image/x_logo.svg',
                                height: 30,
                              ),
                            ],
                          ),
                        ],
                      ),
                      Spacer(),
                      Container(
                        color: Colors.white,
                        height: 808.0,
                        width: 636,
                        margin: EdgeInsets.symmetric(
                          horizontal: 84.0,
                        ),
                        padding:
                            EdgeInsets.symmetric(horizontal: 46, vertical: 62),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Send us a Message',
                              style: GoogleFonts.notoSans(
                                color: Color(0xFF424242),
                                fontWeight: FontWeight.bold,
                                fontSize: 30,
                              ),
                            ),
                            SizedBox(
                              height: 34.0,
                            ),
                            Column(
                              spacing: 30.0,
                              children: [
                                ContactFormField(
                                  labelText: 'Name',
                                ),
                                ContactFormField(
                                  labelText: 'Email Address',
                                ),
                                ContactFormField(
                                  labelText: 'Subject',
                                ),
                                ContactFormField(
                                  labelText: 'Your Message',
                                  minLines: 5,
                                ),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: TextButton(
                                    onPressed: () {},
                                    style: TextButton.styleFrom(
                                      foregroundColor: Colors.white,
                                      backgroundColor: Colors.grey,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 10,
                                      ),
                                    ),
                                    child: Text(
                                      'Send Message',
                                      style: GoogleFonts.notoSans(
                                        color: Colors.white,
                                        fontSize: 14.0,
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 224.0,
                width: double.infinity,
                child: Center(
                  child: KakaoMap(),
                ),
              ),
              Container(
                color: Colors.white,
                height: 300,
              ),
              CopyrightView(),
            ],
          ),
        ),
      ),
    );
  }
}
