import 'package:engineer1_comp/widgets/animated_background.dart';
import 'package:engineer1_comp/widgets/gnb.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CorpInfoScreen extends StatelessWidget {
  const CorpInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: GNB(),
      body: AnimatedBackground(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 48.0,
            children: [
              Container(
                color: Colors.white.withAlpha(130),
                padding: EdgeInsets.symmetric(vertical: 80.0),
                child: Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 60.0,
                    children: [
                      Column(
                        spacing: 60.0,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SvgPicture.asset(
                            'assets/image/Engineer1_logo.svg',
                            fit: BoxFit.contain,
                            height: 100,
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                  '㈜엔지니어1은 콘텐츠 / 커머스 / IT 개발자들이 모여\nIP 기반 커머스와 AI 콘텐츠 개발에 특화된 스튜디오이며\n강력한 Fandom 기반의 IP로 글로벌 시장을 공략합니다.'),
                              SizedBox(height: 24.0),
                              Text(
                                  'AI 기술을 활용하여 팬이 IP 세계관에 직접 참여하고 소통할 수 있는 서비스를 제공하며,\n레거시MD(merchandise)와 디지털 MD의 시너지를 통해\n온·오프라인이 통합된 몰입형 경험을 선사합니다.'),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 400,
                        child: Image.asset(
                            'assets/image/engineer1_infographic.png'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
