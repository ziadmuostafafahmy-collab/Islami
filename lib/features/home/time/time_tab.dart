import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class TimeTab extends StatelessWidget {
  const TimeTab({super.key});

  static const List<Prayer> prayers = [
    Prayer('Fajr', '03:12', 'AM'),
    Prayer('Sunrise', '04:45', 'AM'),
    Prayer('Dhuhr', '01:01', 'PM'),
    Prayer('ASR', '04:38', 'PM'),
    Prayer('Maghrib', '07:57', 'PM'),
    Prayer('Isha', '09:30', 'PM'),
  ];

  static const int _selected = 3;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(12, 14, 12, 12),
            decoration: BoxDecoration(
              color: AppColors.gold,
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('16 Jul, 2024', style: small),
                    Column(
                      children: const [
                        Text('Pray Time', style: small),
                        Text(
                          'Tuesday',
                          style: TextStyle(
                            color: AppColors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                    const Text('09 Muh, 1446', style: small),
                  ],
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 118,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: prayers.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 10),
                    itemBuilder: (_, i) => PrayerChip(
                      prayer: prayers[i],
                      selected: i == _selected,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      'Next Pray - 02:32',
                      style: TextStyle(
                        color: AppColors.black,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(width: 12),
                    Icon(Icons.volume_up_rounded,
                        color: AppColors.black, size: 20),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text('Azkar', style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 10),
          Row(
            children: const [
              Expanded(
                child: AzkarCard(
                  label: 'Evening Azkar',
                  icon: Icons.nightlight_round,
                ),
              ),
              SizedBox(width: 14),
              Expanded(
                child: AzkarCard(
                  label: 'Morning Azkar',
                  icon: Icons.wb_sunny_rounded,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  static const TextStyle small = TextStyle(
    color: AppColors.black,
    fontSize: 13,
    fontWeight: FontWeight.w700,
  );
}

class Prayer {
  final String name;
  final String time;
  final String period;
  const Prayer(this.name, this.time, this.period);
}

class PrayerChip extends StatelessWidget {
  final Prayer prayer;
  final bool selected;
  const PrayerChip({super.key, required this.prayer, required this.selected});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: selected ? 92 : 76,
        height: selected ? 118 : 96,
        decoration: BoxDecoration(
          color: AppColors.black.withValues(alpha: selected ? 0.9 : 0.7),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              prayer.name,
              style: const TextStyle(color: AppColors.white, fontSize: 13),
            ),
            const SizedBox(height: 4),
            Text(
              prayer.time,
              style: TextStyle(
                color: AppColors.white,
                fontSize: selected ? 22 : 17,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              prayer.period,
              style: const TextStyle(color: AppColors.white, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

class AzkarCard extends StatelessWidget {
  final String label;
  final IconData icon;
  const AzkarCard({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 170,
      decoration: BoxDecoration(
        color: AppColors.black.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.gold, width: 1.5),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppColors.gold, size: 70),
          const SizedBox(height: 16),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
