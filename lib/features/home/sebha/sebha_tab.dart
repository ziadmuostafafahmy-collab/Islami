import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  static const List<String> azkar = ['سبحان الله', 'الحمد لله', 'الله أكبر'];
  static const int beadsCount = 33;

  int count = 0;
  int dhikrIndex = 0;
  double turns = 0;

  void onTap() {
    setState(() {
      count++;
      turns += 1 / beadsCount;
      if (count == beadsCount) {
        count = 0;
        dhikrIndex = (dhikrIndex + 1) % azkar.length;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    const double size = 290;

    return Column(
      children: [
        const Text(
          'سَبِّحِ اسْمَ رَبِّكَ gالأعلى',
          style: TextStyle(
            color: AppColors.white,
            fontSize: 28,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: Center(
            child: GestureDetector(
              onTap: onTap,
              child: SizedBox(
                width: size,
                height: size + 50,
                child: Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    Container(
                      width: 22,
                      height: 52,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0xFFFFE9A8), AppColors.gold],
                        ),
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(11),
                          bottom: Radius.circular(22),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 50,
                      child: SizedBox(
                        width: size,
                        height: size,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            AnimatedRotation(
                              turns: turns,
                              duration: const Duration(milliseconds: 250),
                              child: CustomPaint(
                                size: const Size(size, size),
                                painter: BeadsPainter(beadsCount),
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  azkar[dhikrIndex],
                                  style: const TextStyle(
                                    color: AppColors.white,
                                    fontSize: 30,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  '$count',
                                  style: const TextStyle(
                                    color: AppColors.white,
                                    fontSize: 30,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class BeadsPainter extends CustomPainter {
  final int count;
  const BeadsPainter(this.count);

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final beadRadius = size.width * 0.043;
    final ringRadius = size.width / 2 - beadRadius;

    for (int i = 0; i < count; i++) {
      final angle = 2 * math.pi * i / count - math.pi / 2;
      final pos = center +
          Offset(math.cos(angle), math.sin(angle)) * ringRadius;

      final shader = const RadialGradient(
        center: Alignment(-0.35, -0.35),
        colors: [Color(0xFFFFEBB0), AppColors.gold, Color(0xFFB8893B)],
      ).createShader(Rect.fromCircle(center: pos, radius: beadRadius));

      canvas.drawCircle(pos, beadRadius, Paint()..shader = shader);
    }
  }

  @override
  bool shouldRepaint(covariant BeadsPainter old) => old.count != count;
}
