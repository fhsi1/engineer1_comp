import 'package:engineer1_comp/screens/contact_screen.dart';
import 'package:engineer1_comp/screens/corp_info_screen.dart';
import 'package:engineer1_comp/screens/main_screen.dart';
import 'package:engineer1_comp/screens/service_info_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_web_plugins/url_strategy.dart';

Future<void> main() async {
  await dotenv.load(fileName: ".env");
  usePathUrlStrategy();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          pageBuilder: (context, state) {
            // No transition animation
            return NoTransitionPage(child: MainScreen());
          },
        ),
        GoRoute(
          path: '/info',
          pageBuilder: (context, state) {
            return NoTransitionPage(child: CorpInfoScreen());
          },
        ),
        GoRoute(
          path: '/service',
          pageBuilder: (context, state) {
            return NoTransitionPage(child: ServiceInfoScreen());
          },
        ),
        GoRoute(
          path: '/contact',
          pageBuilder: (context, state) {
            return NoTransitionPage(child: ContactScreen());
          },
        ),
      ],
    );

    return MaterialApp.router(
      title: 'engineer1',
      debugShowCheckedModeBanner: false,
      routerConfig: router,
    );
  }
}
