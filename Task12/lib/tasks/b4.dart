import 'dart:io';
import 'package:archive/archive.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:path_provider/path_provider.dart';
import '../u.dart';

Widget b31(BuildContext c) => FutureBuilder<dynamic>(
      future: j('assets/data/countries.json'),
      builder: (c, s) => ListView(children: [
        for (final e in s.data ?? [])
          ListTile(leading: Text(e['flag'], style: const TextStyle(fontSize: 28)), title: Text(e['name']), trailing: Text('+${e['code']}')),
      ]),
    );

Widget b32(BuildContext c) {
  var q = '';
  return FutureBuilder<String>(
    future: rootBundle.loadString('assets/data/cities.csv'),
    builder: (c, s) => StatefulBuilder(builder: (c, t) {
      final l = (s.data ?? '').split('\n').where((e) => e.toLowerCase().startsWith(q.toLowerCase())).toList();
      return Column(children: [
        TextField(onChanged: (v) => t(() => q = v), decoration: const InputDecoration(hintText: 'Первые буквы')),
        Expanded(child: ListView.builder(itemCount: l.length, itemBuilder: (c, i) => ListTile(title: Text(l[i])))),
      ]);
    }),
  );
}

Widget b33(BuildContext c) => FutureBuilder<dynamic>(
      future: j('assets/data/theme_config.json'),
      builder: (c, s) {
        if (!s.hasData) return const SizedBox();
        Color k(String n) => Color(int.parse('FF${s.data[n]}', radix: 16));
        return Container(width: 250, height: 150, color: k('background'), child: Center(child: Text('Тема из JSON', style: TextStyle(color: k('primary'), fontSize: 24))));
      },
    );

Widget b34(BuildContext c) => FutureBuilder<dynamic>(
      future: j('assets/data/faq.json'),
      builder: (c, s) => ListView(children: [for (final e in s.data ?? []) ExpansionTile(title: Text(e['q']), children: [ListTile(title: Text(e['a']))])]),
    );

Widget b35(BuildContext c) => FutureBuilder<dynamic>(
      future: j('assets/data/pdd.json'),
      builder: (c, s) => ListView(children: [
        for (final e in s.data ?? [])
          Card(child: Column(children: [
            Image.asset(e['image']),
            Text(e['text']),
            for (final a in e['answers']) ListTile(title: Text(a)),
          ])),
      ]),
    );

Widget b36(BuildContext c) => FutureBuilder<String>(
      future: rootBundle.loadString('assets/docs/changelog.md'),
      builder: (c, s) => Markdown(data: s.data ?? ''),
    );

Widget b37(BuildContext c) => FutureBuilder<String>(
      future: rootBundle.loadString('assets/certs/public.pem'),
      builder: (c, s) => SingleChildScrollView(padding: const EdgeInsets.all(16), child: SelectableText(s.data ?? '')),
    );

Widget b38(BuildContext c) => info('Тест: test/json_test.dart\nЗапуск: flutter test');

Future<dynamic> fakeApi(String p) async {
  await Future.delayed(const Duration(milliseconds: 500));
  return j(p);
}

Widget b39(BuildContext c) => FutureBuilder<dynamic>(
      future: fakeApi('assets/data/faq.json'),
      builder: (c, s) => s.hasData ? Text('Загружено: ${s.data.length}') : const CircularProgressIndicator(),
    );

Future<List<String>> unzip() async {
  final d = await getApplicationDocumentsDirectory();
  final o = Directory('${d.path}/birds');
  if (!o.existsSync()) {
    final a = ZipDecoder().decodeBytes((await rootBundle.load('assets/zip/birds.zip')).buffer.asUint8List());
    for (final f in a) {
      if (f.isFile) File('${o.path}/${f.name}')..createSync(recursive: true)..writeAsBytesSync(f.content as List<int>);
    }
  }
  return o.listSync().map((e) => e.path).toList();
}

Widget b40(BuildContext c) => FutureBuilder<List<String>>(
      future: unzip(),
      builder: (c, s) => Text((s.data ?? ['...']).join('\n')),
    );
