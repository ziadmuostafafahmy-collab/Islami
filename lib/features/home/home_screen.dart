import 'package:flutter/material.dart';
import '../../core/constants/app_assets.dart';
import 'hadeeth/hadeeth_tab.dart';
import 'quran/quran_tab.dart';
import 'radio/radio_tab.dart';
import 'sebha/sebha_tab.dart';
import 'time/time_tab.dart';
import 'widgets/custom_bottom_nav.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;

  static const List<String> backgrounds = [
    AppAssets.bgQuran,
    AppAssets.bgHadeeth,
    AppAssets.bgSebha,
    AppAssets.bgRadio,
    AppAssets.bgTime,
  ];

  final List<Widget> tabs = const [
    QuranTab(),
    HadeethTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [

          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Image.asset(
              backgrounds[index],
              key: ValueKey(index),
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
              gaplessPlayback: true,
            ),
          ),
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 8, bottom: 12),
                  child: Image.asset(AppAssets.imgHeader, height: 100),
                ),
                Expanded(
                  child: IndexedStack(index: index, children: tabs),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
      ),
    );
  }
}
