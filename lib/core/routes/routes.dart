import 'package:flutter/material.dart';
import '../../features/home/home_screen.dart';
import '../../features/home/quran/sura_details_screen.dart';
import '../../features/home/quran/sura_model.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/splash/splash_screen.dart';

class Routes {
  Routes._();

  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String home = '/home';
  static const String suraDetails = '/sura-details';
  static const String hadithDetails = '/hadith-details';

  static Map<String, WidgetBuilder> get all => {
    splash: (_) => const SplashScreen(),
    onboarding: (_) => const OnboardingScreen(),
    home: (_) => const HomeScreen(),
    suraDetails: (context) {
      final sura = ModalRoute.of(context)!.settings.arguments as Sura;
      return SuraDetailsScreen(sura: sura);
    },
  };
}
