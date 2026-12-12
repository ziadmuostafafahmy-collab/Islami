import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/arabic_numbers.dart';
import 'sura_model.dart';

class SuraDetailsScreen extends StatefulWidget {
  final Sura sura;
  const SuraDetailsScreen({super.key, required this.sura});

  @override
  State<SuraDetailsScreen> createState() => SuraDetailsScreenState();
}

class SuraDetailsScreenState extends State<SuraDetailsScreen> {
  late final Future<List<String>> verses;

  bool cardsView = false;
  int? selected;

  @override
  void initState() {
    super.initState();
    verses = loadVerses();
  }


  Future<List<String>> loadVerses() async {
    final raw = await rootBundle
        .loadString('assets/suras/${widget.sura.number}.txt');
    return raw
        .replaceAll('\uFEFF', '')
        .split('\n')
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.sura.englishName),
        actions: [
          IconButton(
            tooltip: cardsView ? 'Text view' : 'Cards view',
            icon: Icon(
              cardsView ? Icons.notes_rounded : Icons.view_agenda_outlined,
            ),
            onPressed: () => setState(() {
              cardsView = !cardsView;
              selected = null;
            }),
          ),
        ],
      ),
      body: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: IgnorePointer(
              child: Image.asset(
                AppAssets.mosque02,
                fit: BoxFit.fitWidth,
                opacity: const AlwaysStoppedAnimation(0.8),
              ),
            ),
          ),

          Positioned(
            top: 0,
            left: 0,
            child: Image.asset(AppAssets.leftCorner, width: 64),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: Image.asset(AppAssets.rightCorner, width: 64),
          ),
          Column(
            children: [
              const SizedBox(height: 8),
              Header(name: widget.sura.arabicName),
              const SizedBox(height: 12),
              Expanded(
                child: FutureBuilder<List<String>>(
                  future: verses,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState != ConnectionState.done) {
                      return const Center(
                        child: CircularProgressIndicator(color: AppColors.gold),
                      );
                    }
                    if (snapshot.hasError) {
                      return const Center(
                        child: Text('Could not load this sura'),
                      );
                    }
                    final verses = snapshot.data!;
                    return cardsView
                        ? buildCards(verses)
                        : buildText(verses);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }


  Widget buildCards(List<String> verses) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 120),
      itemCount: verses.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (_, i) {
        final selected = this.selected == i;
        return GestureDetector(
          onTap: () => setState(() => this.selected = selected ? null : i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            decoration: BoxDecoration(
              color: selected ? AppColors.gold : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.gold, width: 1.2),
            ),
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Text(
                '[${i + 1}] ${verses[i]}',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: selected ? AppColors.black : AppColors.gold,
                  fontSize: 18,
                  height: 1.8,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget buildText(List<String> verses) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 120),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Text.rich(
          TextSpan(
            children: [
              for (int i = 0; i < verses.length; i++)
                TextSpan(text: '${verses[i]} ﴿${toArabicDigits(i + 1)}﴾ '),
            ],
          ),
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.gold,
            fontSize: 22,
            height: 2,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class Header extends StatelessWidget {
  final String name;
  const Header({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    Widget line() => Expanded(
      child: Container(
        height: 1.2,
        margin: const EdgeInsets.symmetric(horizontal: 10),
        color: AppColors.gold.withValues(alpha: 0.7),
      ),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 70),
      child: Row(
        children: [
          line(),
          Text(name, style: Theme.of(context).textTheme.titleLarge),
          line(),
        ],
      ),
    );
  }
}
