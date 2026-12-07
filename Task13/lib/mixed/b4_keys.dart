import 'dart:async';

import 'package:flutter/material.dart';

import '../task.dart';

class TodoReorder extends StatefulWidget {
  const TodoReorder({super.key});

  @override
  State<TodoReorder> createState() => _TodoReorderState();
}

class _TodoReorderState extends State<TodoReorder> {
  List<String> items = ['Купить хлеб', 'Позвонить маме', 'Сделать зарядку', 'Прочитать главу'];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      height: 300,
      child: ReorderableListView(
        onReorder: (o, n) => setState(() {
          if (n > o) n--;
          items.insert(n, items.removeAt(o));
        }),
        children: [
          for (final t in items) ListTile(key: ValueKey(t), title: Text(t)),
        ],
      ),
    );
  }
}

class SwipeList extends StatefulWidget {
  const SwipeList({super.key});

  @override
  State<SwipeList> createState() => _SwipeListState();
}

class _SwipeListState extends State<SwipeList> {
  List<String> items = List.generate(5, (i) => 'Карточка ${i + 1}');

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        for (final t in items)
          Dismissible(
            key: ValueKey(t),
            onDismissed: (_) => setState(() => items.remove(t)),
            child: Card(child: ListTile(title: Text(t))),
          ),
      ],
    );
  }
}

class FormClear extends StatefulWidget {
  const FormClear({super.key});

  @override
  State<FormClear> createState() => _FormClearState();
}

class _FormClearState extends State<FormClear> {
  final k = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: k,
        child: SizedBox(
          width: 250,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 1; i <= 5; i++)
                TextFormField(decoration: InputDecoration(labelText: 'Поле $i')),
              ElevatedButton(
                onPressed: () => k.currentState!.reset(),
                child: const Text('Очистить'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TabScroll extends StatefulWidget {
  const TabScroll({super.key});

  @override
  State<TabScroll> createState() => _TabScrollState();
}

class _TabScrollState extends State<TabScroll> {
  int i = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () => setState(() => i = 0),
              child: const Text('Список A'),
            ),
            TextButton(
              onPressed: () => setState(() => i = 1),
              child: const Text('Список B'),
            ),
          ],
        ),
        Expanded(
          child: ListView(
            key: PageStorageKey('list$i'),
            children: [
              for (var n = 0; n < 50; n++)
                ListTile(title: Text('Список $i, строка $n')),
            ],
          ),
        ),
      ],
    );
  }
}

class SwitchIcon extends StatefulWidget {
  const SwitchIcon({super.key});

  @override
  State<SwitchIcon> createState() => _SwitchIconState();
}

class _SwitchIconState extends State<SwitchIcon> {
  bool on = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => on = !on),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        child: Icon(
          on ? Icons.light_mode : Icons.dark_mode,
          key: ValueKey(on),
          size: 64,
        ),
      ),
    );
  }
}

class Product {
  final String name;
  final int price;

  const Product(this.name, this.price);
}

class ProductList extends StatelessWidget {
  final List<Product> items;

  const ProductList({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        for (final p in items)
          ListTile(
            key: ObjectKey(p),
            title: Text(p.name),
            trailing: Text('${p.price} ₽'),
          ),
      ],
    );
  }
}

class Calc extends StatefulWidget {
  const Calc({super.key});

  @override
  State<Calc> createState() => _CalcState();
}

class _CalcState extends State<Calc> {
  int v = 0;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () => setState(() => v += 5),
      child: Text('Прибавить 5: $v'),
    );
  }
}

void showCalcSheet(BuildContext context) {
  Key k = UniqueKey();
  showModalBottomSheet(
    context: context,
    builder: (_) => StatefulBuilder(
      builder: (c, setS) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Calc(key: k),
          TextButton(
            onPressed: () => setS(() => k = UniqueKey()),
            child: const Text('Сбросить'),
          ),
        ],
      ),
    ),
  );
}

class HeightProbe extends StatefulWidget {
  const HeightProbe({super.key});

  @override
  State<HeightProbe> createState() => _HeightProbeState();
}

class _HeightProbeState extends State<HeightProbe> {
  final k = GlobalKey();
  double h = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(key: k, width: 200, height: 120, color: Colors.teal),
        ElevatedButton(
          onPressed: () => setState(() => h = k.currentContext!.size!.height),
          child: const Text('Узнать высоту'),
        ),
        Text('$h px'),
      ],
    );
  }
}

final dupKey = GlobalKey();
final otherKey = GlobalKey();

class DupKeyError extends StatelessWidget {
  const DupKeyError({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(key: dupKey, width: 50, height: 50, color: Colors.red),
        Container(key: dupKey, width: 50, height: 50, color: Colors.blue),
      ],
    );
  }
}

class DupKeyFixed extends StatelessWidget {
  const DupKeyFixed({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(key: dupKey, width: 50, height: 50, color: Colors.red),
        Container(key: otherKey, width: 50, height: 50, color: Colors.blue),
      ],
    );
  }
}

class Player extends StatefulWidget {
  const Player({super.key});

  @override
  State<Player> createState() => _PlayerState();
}

class _PlayerState extends State<Player> {
  late Timer timer;
  int s = 0;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 1), (_) => setState(() => s++));
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      alignment: Alignment.center,
      child: Text('Плеер: $s с', style: const TextStyle(color: Colors.white)),
    );
  }
}

class PlayerMove extends StatefulWidget {
  const PlayerMove({super.key});

  @override
  State<PlayerMove> createState() => _PlayerMoveState();
}

class _PlayerMoveState extends State<PlayerMove> {
  final k = GlobalKey();
  bool mini = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        mini
            ? Positioned(
                right: 8,
                bottom: 8,
                child: SizedBox(width: 140, height: 80, child: Player(key: k)),
              )
            : Center(
                child: SizedBox(width: 300, height: 180, child: Player(key: k)),
              ),
        Positioned(
          top: 8,
          left: 8,
          child: ElevatedButton(
            onPressed: () => setState(() => mini = !mini),
            child: const Text('Переключить окно'),
          ),
        ),
      ],
    );
  }
}

final b4Tasks = <Task>[
  Task('31. Интерактивный список To-Do с перестановкой', () => const TodoReorder()),
  Task('32. Удаление свайпом (Dismissible)', () => const SwipeList()),
  Task('33. Сброс формы по кнопке', () => const FormClear()),
  Task('34. Сохранение позиции скролла при переключении табов', () => const TabScroll()),
  Task('35. Анимация замены одного виджета другим', () => const SwitchIcon()),
  Task(
    '36. Кастомный ObjectKey для сущности базы',
    () => const ProductList(items: [Product('Хлеб', 50), Product('Молоко', 80)]),
  ),
  Task('37. Очистка стейта дочернего виджета', () => btn('Открыть калькулятор', showCalcSheet)),
  Task('38. Поиск размера отрендеренного виджета', () => const HeightProbe()),
  Task(
    '39. Предотвращение дублирования ключей',
    () => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        btn('Одинаковые GlobalKey (ошибка)', (c) => open(c, const DupKeyError())),
        btn('Исправлено', (c) => open(c, const DupKeyFixed())),
      ],
    ),
  ),
  Task('40. Перемещение виджета между двумя родителями', () => const PlayerMove()),
];
