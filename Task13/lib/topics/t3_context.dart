import 'package:flutter/material.dart';

import '../task.dart';

class ThemeBox extends StatelessWidget {
  const ThemeBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 100,
      color: Theme.of(context).colorScheme.primary,
    );
  }
}

class OrientationText extends StatelessWidget {
  const OrientationText({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      MediaQuery.orientationOf(context) == Orientation.landscape
          ? 'Альбомная'
          : 'Портретная',
    );
  }
}

class SnackButton extends StatelessWidget {
  const SnackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Нажато в ${DateTime.now().toString().substring(11, 19)}',
          ),
        ),
      ),
      child: const Text('Показать SnackBar'),
    );
  }
}

class DrawerScreen extends StatelessWidget {
  const DrawerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('Builder и Drawer'),
      ),
      drawer: const Drawer(child: Center(child: Text('Меню'))),
      body: Center(
        child: Builder(
          builder: (BuildContext innerContext) {
            return ElevatedButton(
              onPressed: () => Scaffold.of(innerContext).openDrawer(),
              child: const Text('Открыть меню'),
            );
          },
        ),
      ),
    );
  }
}

class FormCheck extends StatelessWidget {
  const FormCheck({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      child: SizedBox(
        width: 250,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              validator: (v) => v == null || v.isEmpty ? 'Поле пустое' : null,
            ),
            const CheckButton(),
          ],
        ),
      ),
    );
  }
}

class CheckButton extends StatelessWidget {
  const CheckButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () => Form.maybeOf(context)?.validate(),
      child: const Text('Проверить'),
    );
  }
}

final t3Tasks = <Task>[
  Task('1. Динамический цвет от темы', () => const ThemeBox()),
  Task('2. Определение ориентации через MediaQuery', () => const OrientationText()),
  Task('3. Показ SnackBar через ScaffoldMessenger', () => const SnackButton()),
  Task('4. Использование виджета Builder', () => const DrawerScreen(), full: true),
  Task('5. Поиск ближайшего родительского стейта', () => const FormCheck()),
];
