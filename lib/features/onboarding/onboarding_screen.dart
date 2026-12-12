import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../core/constants/app_assets.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/routes.dart';
import '../../core/services/prefs_service.dart';

class OnboardingPage {
  final String image;
  final String title;
  final String? subtitle;
  const OnboardingPage(this.image, this.title, [this.subtitle]);
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => OnboardingScreenState();
}

class OnboardingScreenState extends State<OnboardingScreen> {
  final PageController controller = PageController();
  int index = 0;

  static const List<OnboardingPage> pages = [
    OnboardingPage(AppAssets.welcome, 'Welcome To Islami App'),
    OnboardingPage(
      AppAssets.ka3bba,
      'Welcome To Islami',
      'We Are Very Excited To Have You In Our Community',
    ),
    OnboardingPage(
      AppAssets.reading,
      'Reading the Quran',
      'Read, and your Lord is the Most Generous',
    ),
    OnboardingPage(
      AppAssets.bearish,
      'Bearish',
      'Praise the name of your Lord, the Most High',
    ),
    OnboardingPage(
      AppAssets.radio,
      'Holy Quran Radio',
      'You can listen to the Holy Quran Radio through the application for free and easily',
    ),
  ];

  bool get isLast => index == pages.length - 1;

  void next() {
    if (isLast) {
      finish();
    } else {
      controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void back() {
    controller.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  Future<void> finish() async {
    await PrefsService.setOnboardingSeen();
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, Routes.home);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),
            SvgPicture.asset(AppAssets.logo, height: 90),
            Expanded(
              child: PageView.builder(
                controller: controller,
                itemCount: pages.length,
                onPageChanged: (i) => setState(() => index = i),
                itemBuilder: (_, i) => PageContent(page: pages[i]),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Opacity(
                    opacity: index == 0 ? 0 : 1,
                    child: TextButton(
                      onPressed: index == 0 ? null : back,
                      child: const Text('Back'),
                    ),
                  ),
                  Row(
                    children: List.generate(pages.length, (i) {
                      final active = i == index;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        width: active ? 18 : 7,
                        height: 7,
                        decoration: BoxDecoration(
                          color: active
                              ? AppColors.gold
                              : AppColors.gold.withValues(alpha: 0.35),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      );
                    }),
                  ),
                  TextButton(
                    onPressed: next,
                    child: Text(isLast ? 'Finish' : 'Next'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PageContent extends StatelessWidget {
  final OnboardingPage page;
  const PageContent({super.key, required this.page});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        children: [
          Expanded(
            child: Center(child: Image.asset(page.image, fit: BoxFit.contain)),
          ),
          const SizedBox(height: 16),
          Text(page.title, textAlign: TextAlign.center, style: theme.titleMedium),
          if (page.subtitle != null) ...[
            const SizedBox(height: 12),
            Text(page.subtitle!, textAlign: TextAlign.center, style: theme.bodyMedium),
          ],
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
