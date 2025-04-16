import 'package:engineer1_comp/widgets/animated_background.dart';
import 'package:engineer1_comp/widgets/copyright_view.dart';
import 'package:engineer1_comp/widgets/gnb.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class CorpInfoScreen extends StatefulWidget {
  const CorpInfoScreen({super.key});

  @override
  State<CorpInfoScreen> createState() => _CorpInfoScreenState();
}

class _CorpInfoScreenState extends State<CorpInfoScreen> {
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
      body: SizedBox(
        width: double.infinity,
        child: AnimatedBackground(
          child: SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                Container(
                  height: 475,
                ),
                SizedBox(
                  height: 462,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ElementImageView(),
                      ElementTextView(
                        title: '당신을 공감할 수 있도록',
                        contents: '''
ENGINEER1은 자유로운 공간이에요.
나와 같은 취향을 가진 사람들과 함께 웃고 즐기세요.
다른 취향을 가진 사람들과도 서로 이해하고 공감하며 소통할 수 있어요.
이 곳에서 당신은 혼자가 아니랍니다.''',
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 462,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ElementTextView(
                        title: '상상 속 세계를 현실로',
                        contents: '''
우리는 단순한 감상을 넘어, 
작품과 유저가 다양한 방식으로 소통하고 교감할 수 있는 세상을 그리고 있어요.

상상해보세요, 
작품 속 카페에서 주인공이 마셨던 음료를 마시며 주인공과 대화를 나누는 장면을요.
이를 위해 굿즈 기획과 제작, 팝업 이벤트 등을 통해 작품이 현실로 확장되고,
작가와 콘텐츠 회사들이 창작물의 가치를 새롭게 펼칠 수 있도록 도울게요.''',
                      ),
                      ElementImageView(),
                    ],
                  ),
                ),
                SizedBox(
                  height: 462,
                  child: Row(
                    children: [
                      ElementImageView(),
                      ElementTextView(
                        title: '꿈꾸는 모든 이를 위한',
                        contents: '''
나만의 이야기, 꿈꿔본 적 있으신가요? 
하지만 막상 시작하려니 막막하셨죠?

저희는 당신의 상상을 현실로 만들어줄 최고의 도구와 자원을 제공해요.
복잡한 과정은 잊고, 오직 창작에만 몰두하세요. 당신의 무한한 가능성을 펼쳐보세요!''',
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 100,
                ),
                // TODO: Footer
                Container(
                  height: 300,
                  color: Colors.white,
                ),
                CopyrightView()
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ElementTextView extends StatelessWidget {
  final String title;
  final String contents;
  const ElementTextView({
    super.key,
    required this.title,
    required this.contents,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        color: Colors.white,
        padding: EdgeInsets.only(left: 74.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.notoSans(
                color: Color(0xFFF95FA9),
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
            SizedBox(height: 24.0),
            Text(
              contents,
              style: GoogleFonts.notoSans(
                color: Color(0xFF666666),
                fontSize: 18.0,
                height: 2.22,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ElementImageView extends StatelessWidget {
  const ElementImageView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFEFCF7),
            Color(0xFFF9EEF5),
          ],
        ),
      ),
      child: Row(
        children: [
          Container(
            margin: EdgeInsets.symmetric(
              horizontal: 146.0,
              vertical: 58.0,
            ),
            height: 346.0,
            width: 326.0,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(80.0),
            ),
            child: Image.asset('assets/image/corp_info_empathy.png'),
          ),
        ],
      ),
    );
  }
}
