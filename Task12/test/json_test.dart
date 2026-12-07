import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('json', () {
    for (final f in Directory('assets').listSync(recursive: true).whereType<File>().where((f) => f.path.endsWith('.json'))) {
      jsonDecode(f.readAsStringSync());
    }
  });
}
