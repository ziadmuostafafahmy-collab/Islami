import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';

class RadioTab extends StatefulWidget {
  const RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  static const List<String> radios = [
    'Radio Ibrahim Al-Akdar',
    'Radio Al-Quran Al-Kareem',
    'Radio Ahmed Al-trabulsi',
    'Radio Addokali Mohammad Alalim',
  ];

  static const List<String> reciters = [
    'Ibrahim Al-Akdar',
    'Akram Alalaqmi',
    'Majed Al-Enezi',
    'Malik shaibat Alhamed',
  ];

  bool showRadio = true;
  int? playingIndex;
  final Set<int> muted = {};

  List<String> get items => showRadio ? radios : reciters;

  void _switchTab(bool radio) {
    setState(() {
      showRadio = radio;
      playingIndex = null;
      muted.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _TabButton(
                  label: 'Radio',
                  selected: showRadio,
                  onTap: () => _switchTab(true),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _TabButton(
                  label: 'Reciters',
                  selected: !showRadio,
                  onTap: () => _switchTab(false),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (_, i) => RadioCard(
                name: items[i],
                isPlaying: playingIndex == i,
                isMuted: muted.contains(i),
                onPlayTap: () => setState(
                      () => playingIndex = playingIndex == i ? null : i,
                ),
                onMuteTap: () => setState(() {
                  muted.contains(i) ? muted.remove(i) : muted.add(i);
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _TabButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 10),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.gold : AppColors.black.withValues(alpha: 0.7),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? AppColors.black : AppColors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class RadioCard extends StatelessWidget {
  final String name;
  final bool isPlaying;
  final bool isMuted;
  final VoidCallback onPlayTap;
  final VoidCallback onMuteTap;

  const RadioCard({super.key,
    required this.name,
    required this.isPlaying,
    required this.isMuted,
    required this.onPlayTap,
    required this.onMuteTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.gold,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: isPlaying
                ? Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: SvgPicture.asset(
                AppAssets.soundWave,
                fit: BoxFit.fitWidth,
                alignment: Alignment.bottomCenter,
                colorFilter: ColorFilter.mode(
                  AppColors.black.withValues(alpha: 0.35),
                  BlendMode.srcIn,
                ),
              ),
            )
                : Align(
              alignment: Alignment.bottomCenter,
              child: Opacity(
                opacity: 0.35,
                child: Image.asset(
                  AppAssets.mosque02,
                  fit: BoxFit.fitWidth,
                  width: double.infinity,
                ),
              ),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: onPlayTap,
                    child: Icon(
                      isPlaying
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                      color: AppColors.black,
                      size: 46,
                    ),
                  ),
                  const SizedBox(width: 20),
                  GestureDetector(
                    onTap: onMuteTap,
                    child: Icon(
                      isMuted
                          ? Icons.volume_off_rounded
                          : Icons.volume_up_rounded,
                      color: AppColors.black,
                      size: 28,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
