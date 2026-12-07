import 'package:flutter/material.dart';

import '../task.dart';

class SpecialistCard extends StatelessWidget {
  final String name;
  final String role;
  final VoidCallback? onTap;

  const SpecialistCard({
    super.key,
    required this.name,
    required this.role,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(radius: 28, child: Icon(Icons.person)),
            const SizedBox(width: 12),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Chip(label: Text(role)),
              ],
            ),
            const SizedBox(width: 12),
            IconButton(icon: const Icon(Icons.call), onPressed: onTap),
          ],
        ),
      ),
    );
  }
}

class SpecTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const SpecTile({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: Text(value),
      ),
    );
  }
}

class StarRating extends StatelessWidget {
  final double rating;

  const StarRating({super.key, this.rating = 4.5});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 1; i <= 5; i++)
          Icon(
            rating >= i
                ? Icons.star
                : rating >= i - 0.5
                    ? Icons.star_half
                    : Icons.star_border,
            color: Colors.amber,
          ),
      ],
    );
  }
}

enum OrderStatus { done, wait, canceled }

class StatusBadge extends StatelessWidget {
  final OrderStatus status;

  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: {
          OrderStatus.done: Colors.green,
          OrderStatus.wait: Colors.yellow,
          OrderStatus.canceled: Colors.red,
        }[status],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(status.name),
    );
  }
}

class PercentBar extends StatelessWidget {
  final double value;

  const PercentBar({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      height: 24,
      child: Stack(
        alignment: Alignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: LinearProgressIndicator(value: value, minHeight: 24),
          ),
          Text('${(value * 100).round()}%'),
        ],
      ),
    );
  }
}

class QuoteBlock extends StatelessWidget {
  final String text;

  const QuoteBlock({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 280,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(width: 4, color: Colors.indigo),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(fontStyle: FontStyle.italic),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BalanceCard extends StatelessWidget {
  final String balance;
  final String number;

  const BalanceCard({super.key, required this.balance, required this.number});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      height: 180,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Colors.indigo, Colors.purple]),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text('Баланс', style: TextStyle(color: Colors.white70)),
          Text(
            balance,
            style: const TextStyle(color: Colors.white, fontSize: 28),
          ),
          Text(
            '**** **** **** ${number.substring(number.length - 4)}',
            style: const TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }
}

class SettingTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget action;

  const SettingTile({
    super.key,
    required this.icon,
    required this.title,
    required this.action,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      child: ListTile(leading: Icon(icon), title: Text(title), trailing: action),
    );
  }
}

class CategoryTag extends StatelessWidget {
  final String name;
  final int count;
  final VoidCallback onTap;

  const CategoryTag({
    super.key,
    required this.name,
    required this.count,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.indigo.shade50,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(name, style: const TextStyle(color: Colors.black)),
            const SizedBox(width: 8),
            CircleAvatar(
              radius: 10,
              backgroundColor: Colors.grey,
              child: Text(
                '$count',
                style: const TextStyle(fontSize: 11, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EmptyState extends StatelessWidget {
  final VoidCallback onReset;

  const EmptyState({super.key, required this.onReset});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.search_off, size: 96),
        const Text(
          'Ничего не найдено',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        ElevatedButton(onPressed: onReset, child: const Text('Сбросить фильтр')),
      ],
    );
  }
}

final b1Tasks = <Task>[
  Task(
    '1. Визитка специалиста',
    () => SpecialistCard(name: 'Анна Смирнова', role: 'Врач', onTap: () {}),
  ),
  Task(
    '2. Плитка характеристик товара',
    () => const SpecTile(icon: Icons.memory, title: 'Память', value: '8 ГБ'),
  ),
  Task('3. Рейтинг звездами', () => const StarRating()),
  Task(
    '4. Бейдж статуса заказа',
    () => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final s in OrderStatus.values)
          Padding(padding: const EdgeInsets.all(4), child: StatusBadge(status: s)),
      ],
    ),
  ),
  Task('5. Индикатор прогресса с процентами', () => const PercentBar(value: 0.65)),
  Task(
    '6. Цитата с декоративной линией',
    () => const QuoteBlock(text: 'Всё есть виджет.'),
  ),
  Task(
    '7. Карточка баланса карты',
    () => const BalanceCard(balance: '12 500 ₽', number: '1234567812345678'),
  ),
  Task(
    '8. Элемент списка настроек с переключателем',
    () => SettingTile(
      icon: Icons.dark_mode,
      title: 'Тёмная тема',
      action: Switch(value: true, onChanged: (_) {}),
    ),
  ),
  Task(
    '9. Тег категории со счетчиком',
    () => CategoryTag(name: 'Телефоны', count: 12, onTap: () {}),
  ),
  Task('10. Экран пустой выдачи (Empty State)', () => EmptyState(onReset: () {})),
];
