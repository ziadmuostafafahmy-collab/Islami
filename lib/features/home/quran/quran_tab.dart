import 'package:flutter/material.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/routes/routes.dart';
import '../../../core/services/prefs_service.dart';
import 'sura_model.dart';
import 'suras_data.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  final TextEditingController _search = TextEditingController();
  List<int> _recent = [];

  @override
  void initState() {
    super.initState();
    _loadRecent();
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _loadRecent() async {
    final recent = await PrefsService.getRecentSuras();
    if (!mounted) return;
    setState(() => _recent = recent);
  }

  List<Sura> get _filtered {
    final q = _search.text.trim().toLowerCase();
    if (q.isEmpty) return allSuras;
    return allSuras
        .where((s) =>
    s.englishName.toLowerCase().contains(q) ||
        s.arabicName.contains(q))
        .toList();
  }

  Future<void> _openSura(Sura sura) async {
    await PrefsService.addRecentSura(sura.number);
    if (!mounted) return;
    await Navigator.pushNamed(context, Routes.suraDetails, arguments: sura);
    _loadRecent();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final suras = _filtered;
    final showRecent = _recent.isNotEmpty && _search.text.trim().isEmpty;

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverToBoxAdapter(
            child: _SearchField(
              controller: _search,
              onChanged: (_) => setState(() {}),
            ),
          ),
        ),
        if (showRecent)
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text('Most Recently', style: theme.titleMedium),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 130,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    scrollDirection: Axis.horizontal,
                    itemCount: _recent.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 12),
                    itemBuilder: (_, i) {
                      final sura = allSuras[_recent[i] - 1];
                      return _RecentCard(
                        sura: sura,
                        onTap: () => _openSura(sura),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
          sliver: SliverToBoxAdapter(
            child: Text('Suras List', style: theme.titleMedium),
          ),
        ),
        if (suras.isEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(top: 40),
              child: Center(child: Text('No results', style: theme.bodyMedium)),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  if (index.isOdd) {
                    return Divider(
                      color: AppColors.white.withValues(alpha: 0.4),
                      indent: 40,
                      endIndent: 40,
                    );
                  }
                  final sura = suras[index ~/ 2];
                  return _SuraTile(sura: sura, onTap: () => _openSura(sura));
                },
                childCount: suras.length * 2 - 1,
              ),
            ),
          ),
      ],
    );
  }
}

class _SearchField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  const _SearchField({required this.controller, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    OutlineInputBorder border() => OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.gold, width: 1.5),
    );
    return TextField(
      controller: controller,
      onChanged: onChanged,
      style: const TextStyle(color: AppColors.white),
      cursorColor: AppColors.gold,
      decoration: InputDecoration(
        hintText: 'Sura Name',
        hintStyle: TextStyle(color: AppColors.white.withValues(alpha: 0.7)),
        prefixIcon: const Icon(Icons.search, color: AppColors.gold),
        enabledBorder: border(),
        focusedBorder: border(),
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
      ),
    );
  }
}

class _RecentCard extends StatelessWidget {
  final Sura sura;
  final VoidCallback onTap;
  const _RecentCard({required this.sura, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 290,
        padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
        decoration: BoxDecoration(
          color: AppColors.gold,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sura.englishName,
                    style: const TextStyle(
                      color: AppColors.black,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    sura.arabicName,
                    style: const TextStyle(
                      color: AppColors.black,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${sura.versesCount} Verses',
                    style: const TextStyle(color: AppColors.black, fontSize: 14),
                  ),
                ],
              ),
            ),
            Image.asset(AppAssets.quranSura, height: 100),
          ],
        ),
      ),
    );
  }
}

class _SuraTile extends StatelessWidget {
  final Sura sura;
  final VoidCallback onTap;
  const _SuraTile({required this.sura, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            _NumberFrame(number: sura.number),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sura.englishName,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    '${sura.versesCount} Verses',
                    style: const TextStyle(color: AppColors.white, fontSize: 13),
                  ),
                ],
              ),
            ),
            Text(
              sura.arabicName,
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NumberFrame extends StatelessWidget {
  final int number;
  const _NumberFrame({required this.number});

  @override
  Widget build(BuildContext context) {
    Widget square(double angle) => Transform.rotate(
      angle: angle,
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.gold, width: 1.5),
        ),
      ),
    );

    return SizedBox(
      width: 48,
      height: 48,
      child: Stack(
        alignment: Alignment.center,
        children: [
          square(0),
          square(0.785398),
          Text(
            '$number',
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
