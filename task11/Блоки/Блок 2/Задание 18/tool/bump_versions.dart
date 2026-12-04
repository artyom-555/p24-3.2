import 'dart:io';

void main(List<String> args) {
  if (args.length != 1) {
    stderr.writeln('Usage: dart run tool/bump_versions.dart X.Y.Z');
    exitCode = 64;
    return;
  }
  final version = args.single;
  final semver = RegExp(r'^\d+\.\d+\.\d+$');
  if (!semver.hasMatch(version)) {
    stderr.writeln('Version must be X.Y.Z');
    exitCode = 64;
    return;
  }
  final files = Directory('packages').listSync(recursive: true)
      .whereType<File>().where((f) => f.path.endsWith('pubspec.yaml'));
  for (final file in files) {
    final content = file.readAsStringSync();
    final updated = content.replaceFirst(RegExp(r'^version: .*$', multiLine: true), 'version: $version');
    file.writeAsStringSync(updated);
  }
}
