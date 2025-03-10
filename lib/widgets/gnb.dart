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
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.transparent,
      foregroundColor: Colors.transparent,
      scrolledUnderElevation: 0,
      leadingWidth: 40.0,
      leading: SizedBox(),
      titleSpacing: 0.0,
      centerTitle: false,
      title: GestureDetector(
        onTap: () => context.go('/'),
        child: SvgPicture.asset(
          'assets/image/Engineer1_logo.svg',
          height: 32.0,
          fit: BoxFit.contain,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(100.0);
}
