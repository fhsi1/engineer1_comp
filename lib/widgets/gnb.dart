import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class GNB extends StatelessWidget implements PreferredSizeWidget {
  const GNB({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 100.0,
      backgroundColor: Colors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      leadingWidth: 40.0,
      titleSpacing: 0.0,
      centerTitle: true,
      title: GestureDetector(
        onTap: () => context.go('/'),
        child: SvgPicture.asset(
          'assets/image/engineer1_gnb_logo.svg',
          height: 43.0,
          fit: BoxFit.contain,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(100.0);
}
