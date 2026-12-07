import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import '../task.dart';

class ColorTile extends StatefulWidget {
  final int id;

  const ColorTile({super.key, required this.id});

  @override
  State<ColorTile> createState() => _ColorTileState();
}

class _ColorTileState extends State<ColorTile> {
  late Color color;

  @override
  void initState() {
    super.initState();
    color = Colors.primaries[Random().nextInt(Colors.primaries.length)];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 100,
      margin: const EdgeInsets.all(8),
      color: color,
      alignment: Alignment.center,
      child: Text('${widget.id}'),
    );
  }
}

class SwapDemo extends StatefulWidget {
  final bool useKeys;

  const SwapDemo({super.key, required this.useKeys});

  @override
  State<SwapDemo> createState() => _SwapDemoState();
}

class _SwapDemoState extends State<SwapDemo> {
  List<int> ids = [1, 2];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final i in ids)
              ColorTile(key: widget.useKeys ? ValueKey(i) : null, id: i),
          ],
        ),
        ElevatedButton(
          onPressed: () => setState(() => ids = ids.reversed.toList()),
          child: const Text('Поменять местами'),
        ),
      ],
    );
  }
}

class EmailForm extends StatefulWidget {
  const EmailForm({super.key});

  @override
  State<EmailForm> createState() => _EmailFormState();
}

class _EmailFormState extends State<EmailForm> {
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: SizedBox(
        width: 250,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              decoration: const InputDecoration(labelText: 'Email'),
              validator: (v) =>
                  v != null && v.contains('@') ? null : 'Неверный email',
            ),
            ElevatedButton(
              onPressed: () => formKey.currentState!.validate(),
              child: const Text('Проверить'),
            ),
          ],
        ),
      ),
    );
  }
}

class TimerBox extends StatefulWidget {
  const TimerBox({super.key});

  @override
  State<TimerBox> createState() => _TimerBoxState();
}

class _TimerBoxState extends State<TimerBox> {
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

class ResetTimerDemo extends StatefulWidget {
  const ResetTimerDemo({super.key});

  @override
  State<ResetTimerDemo> createState() => _ResetTimerDemoState();
}

class _ResetTimerDemoState extends State<ResetTimerDemo> {
  Key k = UniqueKey();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TimerBox(key: k),
        ElevatedButton(
          onPressed: () => setState(() => k = UniqueKey()),
          child: const Text('Сбросить'),
        ),
      ],
    );
  }
}

class CoordBox extends StatefulWidget {
  const CoordBox({super.key});

  @override
  State<CoordBox> createState() => _CoordBoxState();
}

class _CoordBoxState extends State<CoordBox> {
  final btnKey = GlobalKey();
  String pos = '';

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ElevatedButton(
          key: btnKey,
          onPressed: () {
            final box = btnKey.currentContext!.findRenderObject() as RenderBox;
            setState(() => pos = '${box.localToGlobal(Offset.zero)}');
          },
          child: const Text('Узнать координаты'),
        ),
        Text(pos),
      ],
    );
  }
}

final t4Tasks = <Task>[
  Task('1. Эксперимент со сдвигом стейта', () => const SwapDemo(useKeys: false)),
  Task('2. Исправление бага через ValueKey', () => const SwapDemo(useKeys: true)),
  Task('3. Управление формой через GlobalKey', () => const EmailForm()),
  Task('4. Сброс стейта через UniqueKey', () => const ResetTimerDemo()),
  Task('5. Вычисление абсолютных координат', () => const CoordBox()),
];
