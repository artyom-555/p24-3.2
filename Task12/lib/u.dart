import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

final themeMode = ValueNotifier<ThemeMode>(ThemeMode.light);

class FontModel extends ChangeNotifier {
  String f = 'Brand';
  void set(String v) {
    f = v;
    notifyListeners();
  }
}

class Ctl extends StatefulWidget {
  final Widget Function(BuildContext, AnimationController) b;
  const Ctl(this.b, {super.key});
  @override
  State<Ctl> createState() => _C();
}

class _C extends State<Ctl> with SingleTickerProviderStateMixin {
  late final k = AnimationController(vsync: this);
  @override
  void dispose() {
    k.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext c) => widget.b(c, k);
}

Future<dynamic> j(String p) async => jsonDecode(await rootBundle.loadString(p));

Widget info(String t) => Padding(padding: const EdgeInsets.all(24), child: Text(t, style: const TextStyle(fontSize: 18)));
