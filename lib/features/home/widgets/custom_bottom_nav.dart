import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';

typedef IconBuilder = Widget Function(Color color);

class NavItem {
  final String label;
  final IconBuilder icon;
  const NavItem(this.label, this.icon);
}

Widget svg(String path, Color color) => SvgPicture.asset(
  path,
  width: 24,
  height: 24,
  colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
);

final List<NavItem> items = [
  NavItem('Quran', (c) => svg(AppAssets.iconQuran, c)),
  NavItem('Hadith', (c) => svg(AppAssets.iconHadeeth, c)),
  NavItem('Sebha', (c) => svg(AppAssets.iconSebha, c)),
  NavItem('Radio', (c) => svg(AppAssets.iconRadio, c)),
  NavItem('Time', (c) => Icon(Icons.bar_chart_rounded, color: c, size: 26)),
];

class CustomBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.gold,
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(items.length, (i) {
            final selected = i == currentIndex;
            final item = items[i];
            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onTap(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: EdgeInsets.symmetric(
                  horizontal: selected ? 18 : 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: selected
                      ? AppColors.black.withValues(alpha: 0.6)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    item.icon(selected ? AppColors.white : AppColors.black),
                    if (selected) ...[
                      const SizedBox(height: 2),
                      Text(
                        item.label,
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
