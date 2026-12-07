import 'package:flutter/material.dart';

import 'mixed/b1_stateless.dart';
import 'mixed/b2_stateful.dart';
import 'mixed/b3_context.dart';
import 'mixed/b4_keys.dart';
import 'mixed/b5_scaffold.dart';
import 'task.dart';
import 'topics/t1_stateless.dart';
import 'topics/t2_stateful.dart';
import 'topics/t3_context.dart';
import 'topics/t4_keys.dart';
import 'topics/t5_scaffold.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'tusk13',
        theme: ThemeData(colorSchemeSeed: Colors.indigo),
        darkTheme: ThemeData(
          colorSchemeSeed: Colors.indigo,
          brightness: Brightness.dark,
        ),
        home: const Home(),
      );
}

final sections = <String, List<Task>>{
  'Тема 1. StatelessWidget': t1Tasks,
  'Тема 2. StatefulWidget и жизненный цикл': t2Tasks,
  'Тема 3. BuildContext': t3Tasks,
  'Тема 4. Ключи (Keys)': t4Tasks,
  'Тема 5. MaterialApp и Scaffold': t5Tasks,
  'Блок 1 (1-10). StatelessWidget': b1Tasks,
  'Блок 2 (11-20). StatefulWidget': b2Tasks,
  'Блок 3 (21-30). BuildContext и темы': b3Tasks,
  'Блок 4 (31-40). Состояние и ключи': b4Tasks,
  'Блок 5 (41-50). Scaffold и композиция': b5Tasks,
};

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('tusk13')),
        body: ListView(
          children: [
            for (final e in sections.entries)
              ExpansionTile(
                title: Text(e.key),
                children: [
                  for (final t in e.value)
                    ListTile(
                      title: Text(t.title),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => t.full
                              ? t.build()
                              : Scaffold(
                                  appBar: AppBar(title: Text(t.title)),
                                  body: Center(child: t.build()),
                                ),
                        ),
                      ),
                    ),
                ],
              ),
          ],
        ),
      );
}
