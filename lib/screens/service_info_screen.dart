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
                  title: 'AI',
                ),
                ServiceInfoCard(
                  title: '커머스',
                ),
                ServiceInfoCard(
                  title: '디지털 컨텐츠',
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
