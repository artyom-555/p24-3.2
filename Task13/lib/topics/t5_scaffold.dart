import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../task.dart';

class TransparentBar extends StatelessWidget {
  const TransparentBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        title: const Text('Прозрачный AppBar'),
      ),
      body: const SizedBox.expand(child: ColoredBox(color: Colors.amber)),
    );
  }
}

class CenterFab extends StatelessWidget {
  const CenterFab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FAB по центру')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: const BottomAppBar(
        shape: CircularNotchedRectangle(),
        notchMargin: 6,
        child: SizedBox(height: 40),
      ),
    );
  }
}

class DrawerList extends StatelessWidget {
  const DrawerList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('Боковое меню'),
        actions: [menuBtn()],
      ),
      drawer: Drawer(
        child: ListView(
          children: const [
            UserAccountsDrawerHeader(
              accountName: Text('Иван Петров'),
              accountEmail: Text('ivan@mail.ru'),
            ),
            ListTile(title: Text('Главная')),
            ListTile(title: Text('Профиль')),
            ListTile(title: Text('Настройки')),
          ],
        ),
      ),
      body: const Center(child: Text('Откройте меню')),
    );
  }
}

class SafeScreen extends StatelessWidget {
  const SafeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(alignment: Alignment.topLeft, child: BackButton()),
            Expanded(child: Center(child: Text('Контент вне выреза'))),
          ],
        ),
      ),
    );
  }
}

final t5Tasks = <Task>[
  Task('1. Смена цвета статус-бара', () => const TransparentBar(), full: true),
  Task('2. Центрированная плавающая кнопка', () => const CenterFab(), full: true),
  Task('3. Боковое меню со списком', () => const DrawerList(), full: true),
  Task(
    '4. Нижний лист действий (BottomSheet)',
    () => btn(
      'Открыть окно снизу',
      (c) => showModalBottomSheet(
        context: c,
        builder: (_) => const SizedBox(
          height: 200,
          child: Center(child: Text('Нижний лист')),
        ),
      ),
    ),
  ),
  Task('5. Безопасная зона (SafeArea)', () => const SafeScreen(), full: true),
];
