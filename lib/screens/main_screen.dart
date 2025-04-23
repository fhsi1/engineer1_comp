import 'package:engineer1_comp/widgets/sub_nav_button.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:engineer1_comp/screens/projet_screen.dart';
import 'package:engineer1_comp/widgets/global_nav_button.dart';
// import 'package:engineer1_comp/widgets/sub_nav_button.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    // _controller = VideoPlayerController.asset('assets/video/background.mp4')
    _controller = VideoPlayerController.asset('assets/video/background2.webm')
      ..initialize().then((_) async {
        if (!mounted) return;
        // await _controller.setVolume(0.0); // 무음 설정
        // await _controller.setLooping(true);
        // await _controller.play().catchError((e) => debugPrint("재생 실패: $e"));

        // TODO: await 제거 배포 확인
        _controller.setVolume(0.0);
        _controller.setLooping(true);
        _controller.play().catchError((e) => debugPrint("재생 실패: $e"));
        setState(() {});
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          if (_controller.value.isInitialized)
            SizedBox.expand(
              child: FittedBox(
                fit: BoxFit.cover,
                child: SizedBox(
                  width: _controller.value.size.width,
                  height: _controller.value.size.height,
                  child: VideoPlayer(_controller),
                ),
              ),
            )
          else
            Container(color: Colors.white),
          Container(
            color: Colors.white.withAlpha(200),
            child: Center(
              child: SvgPicture.asset(
                'assets/image/Engineer1_logo.svg',
                height: 200,
              ),
            ),
          ),
          // Padding(
          //   padding: const EdgeInsets.symmetric(vertical: 150.0),
          //   child: Column(
          //     children: [
          //       SvgPicture.asset(
          //         'assets/image/engineer1_logo.svg',
          //         height: 133.0,
          //       ),
          //       const Spacer(),
          //       Row(
          //         spacing: 50.0,
          //         mainAxisAlignment: MainAxisAlignment.center,
          //         children: [
          //           GlobalNavButton(
          //             title: 'ENGINEER1',
          //             icon: Icons.diversity_2_rounded,
          //             onTap: () => context.go('/info'),
          //           ),
          //           GlobalNavButton(
          //             title: 'Service',
          //             icon: Icons.settings_suggest_rounded,
          //             onTap: () => context.go('/service'),
          //           ),
          //           GlobalNavButton(
          //             title: 'Project',
          //             icon: Icons.apps_outage_rounded,
          //             onTap: () {
          //               showDialog(
          //                 context: context,
          //                 barrierColor: Colors.white.withAlpha(200),
          //                 builder: (context) {
          //                   return ProjetScreen();
          //                 },
          //               );
          //             },
          //           ),
          //         ],
          //       ),
          //       const SizedBox(height: 40.0),
          //       Row(
          //         spacing: 32.0,
          //         mainAxisAlignment: MainAxisAlignment.center,
          //         children: [
          //           SubNavButton(
          //             title: 'Contact',
          //             onPressed: () => context.go('/contact'),
          //           ),
          //         ],
          //       ),
          //     ],
          //   ),
          // ),
        ],
      ),
    );
  }
}
