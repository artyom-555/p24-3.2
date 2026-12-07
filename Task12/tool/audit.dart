import 'dart:io';

void main() {
  final files = Directory('assets').listSync(recursive: true).whereType<File>().toList();
  final seen = <int, String>{};
  for (final f in files) {
    final h = Object.hash(f.lengthSync(), Object.hashAll(f.readAsBytesSync()));
    if (seen.containsKey(h)) print('Дубль: ${f.path} = ${seen[h]}');
    seen[h] = f.path;
  }
  for (final f in Directory('assets/images').listSync().whereType<File>()) {
    final n = f.uri.pathSegments.last;
    for (final d in ['2.0x', '3.0x']) {
      if (!File('assets/images/$d/$n').existsSync()) print('Нет $d: $n');
    }
  }
  print('Аудит завершён');
}
