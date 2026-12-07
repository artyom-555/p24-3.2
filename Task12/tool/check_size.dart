import 'dart:io';

void main() {
  var bad = false;
  for (final f in Directory('assets').listSync(recursive: true).whereType<File>()) {
    final p = f.path;
    if ((p.endsWith('.png') || p.endsWith('.jpg') || p.endsWith('.webp')) && !p.contains('heavy') && f.lengthSync() > 500 * 1024) {
      print('Слишком большой: $p');
      bad = true;
    }
  }
  exit(bad ? 1 : 0);
}
