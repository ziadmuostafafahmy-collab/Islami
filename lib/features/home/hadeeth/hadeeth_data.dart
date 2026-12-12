import 'package:flutter/services.dart';

class Hadeeth {
  final String title;
  final String body;
  const Hadeeth({required this.title, required this.body});
}

class HadeethData {
  HadeethData._();

  static List<Hadeeth>? cache;

  static Future<List<Hadeeth>> load() async {
    if (cache != null) return cache!;

    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    final paths = manifest
        .listAssets()
        .where((p) => p.startsWith('assets/hadeeth/'))
        .toList()
      ..sort(_naturalCompare);

    final result = <Hadeeth>[];
    for (final path in paths) {
      final raw = await rootBundle.loadString(path);
      result.addAll(_parse(raw, result.length));
    }
    cache = result;
    return result;
  }

  static List<Hadeeth> _parse(String raw, int startIndex) {
    final text = raw.replaceAll('\uFEFF', '').replaceAll('\r', '');
    final chunks =
    text.split('#').map((c) => c.trim()).where((c) => c.isNotEmpty);

    final list = <Hadeeth>[];
    for (final chunk in chunks) {
      final lines = chunk.split('\n');
      var title = lines.first.trim();
      var body = lines.skip(1).join('\n').trim();
      if (body.isEmpty) {
        body = title;
        title = 'الحديث ${startIndex + list.length + 1}';
      }
      list.add(Hadeeth(title: title, body: body));
    }
    return list;
  }

  static int _naturalCompare(String a, String b) {
    int num(String s) =>
        int.tryParse(RegExp(r'\d+').firstMatch(s.split('/').last)?.group(0) ?? '') ??
            1 << 30;
    final c = num(a).compareTo(num(b));
    return c != 0 ? c : a.compareTo(b);
  }
}
