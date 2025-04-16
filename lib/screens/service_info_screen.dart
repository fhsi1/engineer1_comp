import 'package:engineer1_comp/widgets/animated_background.dart';
import 'package:engineer1_comp/widgets/copyright_view.dart';
import 'package:engineer1_comp/widgets/gnb.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class ServiceInfoScreen extends StatefulWidget {
  const ServiceInfoScreen({super.key});

  @override
  State<ServiceInfoScreen> createState() => _ServiceInfoScreenState();
}

class _ServiceInfoScreenState extends State<ServiceInfoScreen> {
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
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [
              Colors.white,
              Color(0xFFFEFCF7),
              Color(0xFFF9EEF5),
            ],
          ),
        ),
        width: double.infinity,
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
                child: Image.asset(
                  'assets/image/service_info_overview.webp',
                  width: 1200,
                ),
              ),
              Container(
                height: 400.0,
                width: double.infinity,
                color: Colors.white,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      '“ ENGINEER1, 당신의 무한한 상상력을 현실로! “',
                      style: GoogleFonts.notoSans(
                        color: Color(0xFFF95FA9),
                        fontSize: 32.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 34.0),
                    Text(
                      '''ENGINEER1은 상상이 펼쳐지는 공간이에요. 
마음껏 즐기며 상상이 현실이 되는 순간을 경험해보세요. 
ENGINEER1이 당신의 놀라운 여정을 함께 할게요.''',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.notoSans(
                        color: Color(0xFF666666),
                        fontSize: 24,
                        height: 1.875,
                      ),
                    ),
                  ],
                ),
              ),
              // TODO : Element Here
              Container(
                height: 500,
              ),
              Container(
                color: Colors.white,
                height: 300.0,
              ),
              CopyrightView(),
            ],
          ),
        ),
      ),
    );
  }
}

class ServiceInfoCard extends StatelessWidget {
  // final String image;
  final String title;
  // final String contents;

  const ServiceInfoCard({
    super.key,
    // required this.image,
    required this.title,
    // required this.contents,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 400,
      width: 400,
      padding: EdgeInsets.all(32.0),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(36.0),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 12.0,
        children: [
          // Image.asset(
          //   image,
          // ),
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18.0,
            ),
          ),
          // Padding(
          //   padding: EdgeInsets.only(top: 12.0),
          //   child: Text(
          //     contents,
          //   ),
          // )
        ],
      ),
    );
  }
}
