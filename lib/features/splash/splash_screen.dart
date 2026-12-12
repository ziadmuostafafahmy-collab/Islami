import 'package:flutter/material.dart';
import '../../core/constants/app_assets.dart';
import '../../core/routes/routes.dart';
import '../../core/services/prefs_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    goNext();
  }

  Future<void> goNext() async {
    final seen = await PrefsService.isOnboardingSeen();
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    Navigator.pushReplacementNamed(
      context,
      seen ? Routes.home : Routes.onboarding,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Image.asset(AppAssets.splash, fit: BoxFit.cover),
      ),
    );
  }
}
