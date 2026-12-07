import 'package:flutter/material.dart';

class Task {
  final String title;
  final Widget Function() build;
  final bool full;

  Task(this.title, this.build, {this.full = false});
}

Widget btn(String text, void Function(BuildContext) f) => Builder(
      builder: (c) => ElevatedButton(onPressed: () => f(c), child: Text(text)),
    );

void open(BuildContext c, Widget w) => Navigator.push(
      c,
      MaterialPageRoute(
        builder: (_) => Scaffold(appBar: AppBar(), body: Center(child: w)),
      ),
    );

Widget menuBtn() => Builder(
      builder: (c) => IconButton(
        icon: const Icon(Icons.menu),
        onPressed: () => Scaffold.of(c).openDrawer(),
      ),
    );
