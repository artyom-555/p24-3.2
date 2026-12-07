import 'package:flutter/material.dart';

import '../task.dart';

class CourseCard extends StatelessWidget {
  final String title;
  final String teacher;
  final double oldPrice;
  final double newPrice;

  const CourseCard({
    super.key,
    required this.title,
    required this.teacher,
    required this.oldPrice,
    required this.newPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(teacher),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '$oldPrice',
                  style: const TextStyle(decoration: TextDecoration.lineThrough),
                ),
                const SizedBox(width: 8),
                Text('$newPrice', style: const TextStyle(color: Colors.red)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class NetworkStatus extends StatelessWidget {
  final bool online;

  const NetworkStatus({super.key, required this.online});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          online ? Icons.wifi : Icons.wifi_off,
          color: online ? Colors.green : Colors.grey,
        ),
        const SizedBox(width: 8),
        Text(online ? 'Онлайн' : 'Офлайн'),
      ],
    );
  }
}

class IconTextButton extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onTap;

  const IconTextButton({
    super.key,
    required this.icon,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon),
      label: Text(text),
    );
  }
}

class ItemTile extends StatelessWidget {
  final IconData icon;
  final String text;

  const ItemTile({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [Icon(icon), const SizedBox(width: 8), Text(text)],
    );
  }
}

class ConstTest extends StatefulWidget {
  const ConstTest({super.key});

  @override
  State<ConstTest> createState() => _ConstTestState();
}

class _ConstTestState extends State<ConstTest> {
  int n = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ElevatedButton(
          onPressed: () => setState(() => n++),
          child: Text('Нажато: $n'),
        ),
        const ConstChild(),
        PlainChild(),
      ],
    );
  }
}

class ConstChild extends StatelessWidget {
  const ConstChild({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint('build ConstChild');
    return const Text('с const');
  }
}

class PlainChild extends StatelessWidget {
  const PlainChild({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint('build PlainChild');
    return const Text('без const');
  }
}

final t1Tasks = <Task>[
  Task(
    '1. Карточка курса со скидкой',
    () => const CourseCard(
      title: 'Flutter с нуля',
      teacher: 'Иван Петров',
      oldPrice: 100,
      newPrice: 70,
    ),
  ),
  Task(
    '2. Индикатор сетевого статуса',
    () => const Column(
      mainAxisSize: MainAxisSize.min,
      children: [NetworkStatus(online: true), NetworkStatus(online: false)],
    ),
  ),
  Task(
    '3. Кнопка с иконкой и текстом',
    () => IconTextButton(icon: Icons.add, text: 'Добавить', onTap: () {}),
  ),
  Task(
    '4. Рефакторинг метода в виджет',
    () => const ItemTile(icon: Icons.star, text: 'Элемент списка'),
  ),
  Task('5. Тестирование константности', () => const ConstTest()),
];
