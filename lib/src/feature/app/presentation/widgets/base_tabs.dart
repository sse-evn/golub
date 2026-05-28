import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:golub/src/core/theme/resources.dart';

class CustomTabWidget extends StatelessWidget {
  final String icon;
  final String activeIcon;
  final String title;
  final int currentIndex;
  final int tabIndex;
  final int? count;
  const CustomTabWidget({
    super.key,
    required this.icon,
    required this.activeIcon,
    required this.title,
    required this.currentIndex,
    required this.tabIndex,
    this.count,
  });

  @override
  Widget build(BuildContext context) {
    final bool isActive = currentIndex == tabIndex;

    return Tab(
      text: title,
      iconMargin: const EdgeInsets.only(bottom: 8),
      icon: SvgPicture.asset(
        isActive ? activeIcon : icon,
        width: 24,
        height: 24,
        color: isActive ? AppColors.primary : Colors.white,
      ),
    );
  }
}

class TabDotIndicator extends Decoration {
  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _TopIndicatorBoxDark();
  }
}

class _TopIndicatorBoxDark extends BoxPainter {
  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration cfg) {}
}
