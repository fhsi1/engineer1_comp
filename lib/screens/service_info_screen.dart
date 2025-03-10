import 'package:engineer1_comp/widgets/gnb.dart';
import 'package:flutter/material.dart';

class ServiceInfoScreen extends StatelessWidget {
  const ServiceInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: GNB(),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(bottom: 100.0),
        child: Column(
          spacing: 48.0,
          children: [
            Container(
              height: 200,
              color: Colors.grey.shade100,
              child: Center(
                child: Text(
                  'AI × 팬덤이 만드는 차세대 엔터테인먼트 플랫폼',
                  style: TextStyle(
                    color: Color(0xFFE90C66),
                    fontWeight: FontWeight.bold,
                    fontSize: 28.0,
                  ),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 36.0,
              children: [
                ServiceInfoCard(
                  title: 'AI 캐릭터 채팅',
                  contents:
                      '저희만의 독창적인 IP와 매력 넘치는 캐릭터들과 소통해보세요. 캐릭터와의 관계가 깊어질수록 더 특별한 일들이 일어날거에요. 캐릭터가 당신에게 하고 싶은 말이 궁금하지 않으신가요?',
                  image: 'assets/image/character.png',
                ),
                ServiceInfoCard(
                  title: '커머스',
                  contents:
                      '작품 속 세계에 들어가 감동과 연결을 느낄 수 있는 새로운 경험을 선사합니다. 작품의 분위기와 이야기가 살아 숨쉬는 제품들로 여러분의 일상에 특별함을 더해요. 보고, 만지고, 느끼며 작품과 하나가 되는 순간을 통해 매일이 더 생생해질 거예요.',
                  image: 'assets/image/commerce.png',
                ),
                ServiceInfoCard(
                  title: '스토리 창작',
                  contents:
                      '여러분의 상상을 쉽게 풀어내고 세상에 알릴 수 있는 든든한 지원군이 되어줍니다. 창작의 어려움을 덜어주고 영감을 더하며, 원하는 세계관과 캐릭터를 자유롭게 구현할 수 있어 누구나 작가가 될 수 있어요. 여러분의 이야기가 많은 이들에게 감동을 줄 수 있도록 도와드릴게요.',
                  image: 'assets/image/story.png',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ServiceInfoCard extends StatelessWidget {
  final String image;
  final String title;
  final String contents;

  const ServiceInfoCard({
    super.key,
    required this.image,
    required this.title,
    required this.contents,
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
          Image.asset(
            image,
          ),
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18.0,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 12.0),
            child: Text(
              contents,
            ),
          )
        ],
      ),
    );
  }
}
