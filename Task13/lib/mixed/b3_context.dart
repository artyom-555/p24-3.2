import 'package:flutter/material.dart';

import '../task.dart';

class ResponsiveTitle extends StatelessWidget {
  const ResponsiveTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Заголовок',
      style: TextStyle(fontSize: MediaQuery.sizeOf(context).width * 0.05),
    );
  }
}

Future<bool?> showConfirmDialog(BuildContext context) {
  return showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      title: const Text('Подтвердить?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(c, false),
          child: const Text('Нет'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(c, true),
          child: const Text('Да'),
        ),
      ],
    ),
  );
}

class UndoButton extends StatelessWidget {
  const UndoButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Действие выполнено'),
          action: SnackBarAction(label: 'Отменить действие', onPressed: () {}),
        ),
      ),
      child: const Text('Выполнить'),
    );
  }
}

class DarkCheck extends StatelessWidget {
  const DarkCheck({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      MediaQuery.platformBrightnessOf(context) == Brightness.dark
          ? 'Активна темная тема'
          : 'Активна светлая тема',
    );
  }
}

class FormReset extends StatelessWidget {
  const FormReset({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      child: SizedBox(
        width: 250,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(initialValue: 'Привет'),
            const ResetButton(),
          ],
        ),
      ),
    );
  }
}

class ResetButton extends StatelessWidget {
  const ResetButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () => Form.of(context).reset(),
      child: const Text('Сбросить'),
    );
  }
}

class TopPadding extends StatelessWidget {
  const TopPadding({super.key});

  @override
  Widget build(BuildContext context) {
    return Text('Верхний отступ: ${MediaQuery.paddingOf(context).top}');
  }
}

class UnfocusArea extends StatelessWidget {
  const UnfocusArea({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => FocusScope.of(context).unfocus(),
      child: const Center(
        child: SizedBox(width: 250, child: TextField()),
      ),
    );
  }
}

class ArgsScreen extends StatelessWidget {
  const ArgsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Text('${ModalRoute.of(context)!.settings.arguments}'),
      ),
    );
  }
}

class ColorPick extends StatefulWidget {
  const ColorPick({super.key});

  @override
  State<ColorPick> createState() => _ColorPickState();
}

class _ColorPickState extends State<ColorPick> {
  Color color = Colors.grey;

  Future<void> pick() async {
    final c = await showDialog<Color>(
      context: context,
      builder: (d) => SimpleDialog(
        children: [
          for (final x in [Colors.red, Colors.green, Colors.blue])
            SimpleDialogOption(
              onPressed: () => Navigator.pop(d, x),
              child: Container(height: 32, color: x),
            ),
        ],
      ),
    );
    if (c != null) setState(() => color = c);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 100, height: 100, color: color),
        ElevatedButton(onPressed: pick, child: const Text('Выбрать цвет')),
      ],
    );
  }
}

class LocalTheme extends StatelessWidget {
  const LocalTheme({super.key});

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
          ),
        ),
      ),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton(
            onPressed: () {},
            child: const Text('Кнопка в карточке'),
          ),
        ),
      ),
    );
  }
}

final b3Tasks = <Task>[
  Task('21. Адаптивный размер шрифта под экран', () => const ResponsiveTitle()),
  Task(
    '22. Кастомный показ диалога подтверждения',
    () => btn(
      'Показать диалог',
      (c) async => debugPrint('${await showConfirmDialog(c)}'),
    ),
  ),
  Task('23. Кнопка вызова SnackBar с отменой', () => const UndoButton()),
  Task('24. Проверка доступности темной темы', () => const DarkCheck()),
  Task('25. Глубокий поиск формы (FormState)', () => const FormReset()),
  Task('26. Определение наличия экранного выреза', () => const TopPadding()),
  Task('27. Программное закрытие клавиатуры', () => const UnfocusArea()),
  Task(
    '28. Чтение аргументов маршрута',
    () => btn(
      'Открыть экран с аргументом',
      (c) => Navigator.push(
        c,
        MaterialPageRoute(
          settings: const RouteSettings(arguments: 'Привет из аргумента'),
          builder: (_) => const ArgsScreen(),
        ),
      ),
    ),
  ),
  Task('29. Динамический диалог выбора цвета', () => const ColorPick()),
  Task('30. Изоляция локальной темы', () => const LocalTheme()),
];
