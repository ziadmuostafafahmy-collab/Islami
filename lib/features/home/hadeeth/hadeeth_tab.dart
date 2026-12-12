import 'package:flutter/material.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import 'hadeeth_data.dart';

class HadeethTab extends StatefulWidget {
  const HadeethTab({super.key});

  @override
  State<HadeethTab> createState() => _HadeethTabState();
}

class _HadeethTabState extends State<HadeethTab> {
  final PageController controller = PageController(viewportFraction: 0.78);
  late final Future<List<Hadeeth>> future;

  @override
  void initState() {
    super.initState();
    future = HadeethData.load();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Hadeeth>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.gold),
          );
        }
        if (snapshot.hasError || (snapshot.data?.isEmpty ?? true)) {
          return const Center(child: Text('Could not load hadeeth'));
        }

        final items = snapshot.data!;
        return PageView.builder(
          controller: controller,
          itemCount: items.length,
          itemBuilder: (context, i) {
            return AnimatedBuilder(
              animation: controller,
              builder: (context, child) {
                double page = 0;
                if (controller.hasClients &&
                    controller.position.haveDimensions) {
                  page = controller.page ?? 0;
                }

                final scale = (1 - (page - i).abs() * 0.12).clamp(0.85, 1.0);
                return Transform.scale(scale: scale, child: child);
              },
              child: Padding(
                padding: const EdgeInsets.fromLTRB(6, 8, 6, 20),
                child: _HadeethCard(hadeeth: items[i]),
              ),
            );
          },
        );
      },
    );
  }
}

class _HadeethCard extends StatelessWidget {
  final Hadeeth hadeeth;
  const _HadeethCard({required this.hadeeth});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
          decoration: BoxDecoration(
            color: AppColors.gold,
            borderRadius: BorderRadius.circular(24),
            image: const DecorationImage(
              image: AssetImage(AppAssets.hadithCard),
              fit: BoxFit.fill,
              opacity: 0.3,
            ),
          ),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Column(
              children: [
                Text(
                  hadeeth.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.black,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: SingleChildScrollView(
                    child: Text(
                      hadeeth.body,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppColors.black,
                        fontSize: 16,
                        height: 1.8,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        Positioned(
          top: 8,
          left: 8,
          child: Image.asset(AppAssets.leftCorner, width: 48),
        ),
        Positioned(
          top: 8,
          right: 8,
          child: Image.asset(AppAssets.rightCorner, width: 48),
        ),
      ],
    );
  }
}
