import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import '../u.dart';

Widget a41(BuildContext c) => FutureBuilder<String>(
      future: rootBundle.loadString('assets/docs/privacy.txt'),
      builder: (c, s) => SingleChildScrollView(padding: const EdgeInsets.all(16), child: Text(s.data ?? '')),
    );

class City {
  final String name;
  City(this.name);
}

class Region {
  final String name;
  final List<City> cities;
  Region.fromJson(Map<String, dynamic> j)
      : name = j['name'],
        cities = [for (final x in j['cities']) City(x)];
}

Widget a42(BuildContext c) => FutureBuilder<dynamic>(
      future: j('assets/data/regions.json'),
      builder: (c, s) {
        final l = [for (final e in s.data ?? []) Region.fromJson(e)];
        return ListView(children: [
          for (final r in l) ExpansionTile(title: Text(r.name), children: [for (final x in r.cities) ListTile(title: Text(x.name))]),
        ]);
      },
    );

Future<File> copyDb() async {
  final d = await getApplicationDocumentsDirectory();
  final f = File('${d.path}/prepopulated.db');
  if (!await f.exists()) {
    final b = await rootBundle.load('assets/db/prepopulated.db');
    await f.writeAsBytes(b.buffer.asUint8List());
  }
  return f;
}

Widget a43(BuildContext c) => FutureBuilder<File>(
      future: copyDb(),
      builder: (c, s) => Text(s.hasData ? '${s.data!.path}\n${s.data!.lengthSync()} байт' : '...'),
    );

Widget a44(BuildContext c) => FutureBuilder<String>(
      future: DefaultAssetBundle.of(c).loadString('assets/docs/privacy.txt'),
      builder: (c, s) => Padding(
        padding: const EdgeInsets.all(16),
        child: Text('Символов: ${s.data?.length}\n\nDefaultAssetBundle.of(context) берёт бандл из дерева виджетов. В тесте его можно подменить через DefaultAssetBundle(bundle: фейковый, child: ...) и не читать настоящие файлы. rootBundle глобальный, подменить его в виджете нельзя.'),
      ),
    );

Widget a45(BuildContext c) => FutureBuilder<ByteData>(
      future: rootBundle.load('assets/audio/click.mp3'),
      builder: (c, s) => Text(s.hasData ? '${(s.data!.lengthInBytes / 1024).toStringAsFixed(2)} КБ' : '...'),
    );
