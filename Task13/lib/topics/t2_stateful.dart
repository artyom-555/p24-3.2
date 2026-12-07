import 'dart:async';

import 'package:flutter/material.dart';

import '../task.dart';

class StopwatchBox extends StatefulWidget {
  const StopwatchBox({super.key});

  @override
  State<StopwatchBox> createState() => _StopwatchBoxState();
}

class _StopwatchBoxState extends State<StopwatchBox> {
  late Timer timer;
  int seconds = 0;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => setState(() => seconds++),
    );
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text('$seconds', style: const TextStyle(fontSize: 48));
  }
}

class LeakPage extends StatefulWidget {
  const LeakPage({super.key});

  @override
  State<LeakPage> createState() => _LeakPageState();
}

class _LeakPageState extends State<LeakPage> {
  @override
  void initState() {
    super.initState();
    Timer.periodic(const Duration(seconds: 1), (_) => debugPrint('tick'));
  }

  @override
  Widget build(BuildContext context) {
    return const Text('Закройте экран');
  }
}

class ColorFollower extends StatefulWidget {
  final Color color;

  const ColorFollower({super.key, required this.color});

  @override
  State<ColorFollower> createState() => _ColorFollowerState();
}

class _ColorFollowerState extends State<ColorFollower> {
  late Color c;

  @override
  void initState() {
    super.initState();
    c = widget.color;
  }

  @override
  void didUpdateWidget(covariant ColorFollower oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.color != widget.color) {
      c = widget.color;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      width: 100,
      height: 100,
      color: c,
    );
  }
}

class ColorParent extends StatefulWidget {
  const ColorParent({super.key});

  @override
  State<ColorParent> createState() => _ColorParentState();
}

class _ColorParentState extends State<ColorParent> {
  bool red = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ColorFollower(color: red ? Colors.red : Colors.blue),
        ElevatedButton(
          onPressed: () => setState(() => red = !red),
          child: const Text('Сменить цвет'),
        ),
      ],
    );
  }
}

class InputForm extends StatefulWidget {
  const InputForm({super.key});

  @override
  State<InputForm> createState() => _InputFormState();
}

class _InputFormState extends State<InputForm> {
  late TextEditingController controller;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(controller: controller),
          ElevatedButton(
            onPressed: () => setState(() {}),
            child: const Text('Показать'),
          ),
          Text(controller.text),
        ],
      ),
    );
  }
}

class SafeDelay extends StatefulWidget {
  const SafeDelay({super.key});

  @override
  State<SafeDelay> createState() => _SafeDelayState();
}

class _SafeDelayState extends State<SafeDelay> {
  String text = 'Ожидание';

  Future<void> load() async {
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => text = 'Готово');
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(text),
        ElevatedButton(onPressed: load, child: const Text('Загрузить')),
      ],
    );
  }
}

final t2Tasks = <Task>[
  Task('1. Таймер на базе StatefulWidget', () => const StopwatchBox()),
  Task(
    '2. Эксперимент с утечкой памяти',
    () => btn('Открыть и закрыть экран', (c) => open(c, const LeakPage())),
  ),
  Task('3. Отслеживание изменений в didUpdateWidget', () => const ColorParent()),
  Task('4. Поле ввода с TextEditingController', () => const InputForm()),
  Task('5. Безопасный вызов setState', () => const SafeDelay()),
];
