import 'package:flutter/material.dart';

import '../task.dart';

class ProfileScroll extends StatelessWidget {
  const ProfileScroll({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text('Профиль'),
              background: ColoredBox(
                color: Colors.indigo,
                child: Center(
                  child: CircleAvatar(radius: 40, child: Icon(Icons.person)),
                ),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (c, i) => ListTile(title: Text('Пункт $i')),
              childCount: 30,
            ),
          ),
        ],
      ),
    );
  }
}

class PlayerSheet extends StatelessWidget {
  const PlayerSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Плеер')),
      body: const Center(child: Text('Содержимое')),
      bottomSheet: Container(
        height: 70,
        color: Colors.indigo.shade100,
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Icon(Icons.skip_previous),
            Icon(Icons.play_arrow),
            Icon(Icons.skip_next),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Главная'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Профиль'),
        ],
      ),
    );
  }
}

class TwoFabs extends StatelessWidget {
  const TwoFabs({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Две кнопки')),
      floatingActionButton: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: 'a',
            onPressed: () {},
            child: const Icon(Icons.add),
          ),
          const SizedBox(width: 16),
          FloatingActionButton(
            heroTag: 'b',
            onPressed: () {},
            child: const Icon(Icons.edit),
          ),
        ],
      ),
    );
  }
}

class SettingsGroup extends StatelessWidget {
  final List<Widget> children;

  const SettingsGroup({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.black12,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(children: children),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Настройки')),
      body: ListView(
        children: const [
          SettingsGroup(
            children: [
              ListTile(leading: Icon(Icons.wifi), title: Text('Wi-Fi')),
              ListTile(leading: Icon(Icons.bluetooth), title: Text('Bluetooth')),
            ],
          ),
          SettingsGroup(
            children: [
              ListTile(
                leading: Icon(Icons.notifications),
                title: Text('Уведомления'),
              ),
              ListTile(leading: Icon(Icons.language), title: Text('Язык')),
            ],
          ),
        ],
      ),
    );
  }
}

class WaveBorder extends RoundedRectangleBorder {
  const WaveBorder();

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    return Path()
      ..lineTo(0, rect.height - 20)
      ..quadraticBezierTo(
        rect.width / 4,
        rect.height,
        rect.width / 2,
        rect.height - 20,
      )
      ..quadraticBezierTo(
        rect.width * 3 / 4,
        rect.height - 40,
        rect.width,
        rect.height - 20,
      )
      ..lineTo(rect.width, 0)
      ..close();
  }
}

class WaveBar extends StatelessWidget {
  const WaveBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Волна'),
        shape: const WaveBorder(),
        toolbarHeight: 100,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: const Center(child: Text('Содержимое')),
    );
  }
}

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Оформление заказа')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: 20,
              itemBuilder: (c, i) => ListTile(
                title: Text('Товар ${i + 1}'),
                trailing: const Text('100 ₽'),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.black12,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Итого: 2000 ₽'),
                ElevatedButton(onPressed: () {}, child: const Text('Оплатить')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class LoadingOverlay extends StatefulWidget {
  const LoadingOverlay({super.key});

  @override
  State<LoadingOverlay> createState() => _LoadingOverlayState();
}

class _LoadingOverlayState extends State<LoadingOverlay> {
  bool loading = false;

  Future<void> send() async {
    setState(() => loading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(title: const Text('Отправка данных')),
          body: Center(
            child: ElevatedButton(onPressed: send, child: const Text('Отправить')),
          ),
        ),
        if (loading)
          const Positioned.fill(
            child: ColoredBox(
              color: Colors.black54,
              child: Center(child: CircularProgressIndicator()),
            ),
          ),
      ],
    );
  }
}

class ProfileDrawer extends StatefulWidget {
  const ProfileDrawer({super.key});

  @override
  State<ProfileDrawer> createState() => _ProfileDrawerState();
}

class _ProfileDrawerState extends State<ProfileDrawer> {
  bool small = false;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.all(16),
              width: small ? 48 : 112,
              height: small ? 48 : 112,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.indigo,
              ),
              child: const Icon(Icons.person, color: Colors.white),
            ),
          ),
          ExpansionTile(
            title: const Text('Аккаунт'),
            onExpansionChanged: (v) => setState(() => small = v),
            children: const [
              ListTile(title: Text('Профиль')),
              ListTile(title: Text('Выйти')),
            ],
          ),
        ],
      ),
    );
  }
}

class DrawerProfileScreen extends StatelessWidget {
  const DrawerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('Меню с профилем'),
        actions: [menuBtn()],
      ),
      drawer: const ProfileDrawer(),
    );
  }
}

class NestedNav extends StatefulWidget {
  const NestedNav({super.key});

  @override
  State<NestedNav> createState() => _NestedNavState();
}

class _NestedNavState extends State<NestedNav> {
  int tab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Вложенные навигаторы')),
      body: IndexedStack(
        index: tab,
        children: [
          Navigator(
            onGenerateRoute: (s) => MaterialPageRoute(
              builder: (_) =>
                  s.name == '/detail' ? const NavDetail() : const NavRoot(),
            ),
          ),
          const Center(child: Text('Вкладка 2')),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: tab,
        onTap: (i) => setState(() => tab = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Вкладка 1'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Вкладка 2'),
        ],
      ),
    );
  }
}

class NavRoot extends StatelessWidget {
  const NavRoot({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.pushNamed(context, '/detail'),
          child: const Text('Открыть детали'),
        ),
      ),
    );
  }
}

class NavDetail extends StatelessWidget {
  const NavDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Назад внутри вкладки'),
        ),
      ),
    );
  }
}

class BankScreen extends StatelessWidget {
  const BankScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        title: const Text('Банк'),
        actions: const [NotificationBell(count: 3)],
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [Colors.indigo, Colors.purple]),
          ),
        ),
      ),
      body: Column(
        children: [
          CardsPager(),
          const QuickActions(),
          const Expanded(child: OperationsList()),
        ],
      ),
    );
  }
}

class NotificationBell extends StatelessWidget {
  final int count;

  const NotificationBell({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        IconButton(icon: const Icon(Icons.notifications), onPressed: () {}),
        Positioned(
          right: 8,
          top: 8,
          child: CircleAvatar(
            radius: 8,
            backgroundColor: Colors.red,
            child: Text(
              '$count',
              style: const TextStyle(fontSize: 10, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}

class BankCard extends StatelessWidget {
  final String number;
  final Color color;

  const BankCard({super.key, required this.number, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.all(16),
      alignment: Alignment.bottomLeft,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        number,
        style: const TextStyle(color: Colors.white, fontSize: 18),
      ),
    );
  }
}

class CardsPager extends StatelessWidget {
  CardsPager({super.key});

  final controller = PageController(viewportFraction: 0.9);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: PageView(
        controller: controller,
        children: const [
          BankCard(number: '**** 1234', color: Colors.indigo),
          BankCard(number: '**** 5678', color: Colors.teal),
          BankCard(number: '**** 9012', color: Colors.deepOrange),
        ],
      ),
    );
  }
}

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          QuickButton(icon: Icons.send, label: 'Перевод'),
          QuickButton(icon: Icons.phone_android, label: 'Телефон'),
          QuickButton(icon: Icons.receipt, label: 'Платежи'),
          QuickButton(icon: Icons.more_horiz, label: 'Ещё'),
        ],
      ),
    );
  }
}

class QuickButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const QuickButton({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            shape: const CircleBorder(),
            padding: const EdgeInsets.all(16),
          ),
          child: Icon(icon),
        ),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class OperationsList extends StatelessWidget {
  const OperationsList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 10,
      itemBuilder: (c, i) => Dismissible(
        key: ValueKey('op$i'),
        direction: DismissDirection.startToEnd,
        confirmDismiss: (_) async {
          ScaffoldMessenger.of(c).showSnackBar(
            const SnackBar(content: Text('Платёж повторён')),
          );
          return false;
        },
        background: Container(
          color: Colors.green,
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.only(left: 16),
          child: const Icon(Icons.replay, color: Colors.white),
        ),
        child: ListTile(
          leading: const Icon(Icons.shopping_cart),
          title: Text('Операция ${i + 1}'),
          trailing: Text('-${(i + 1) * 100} ₽'),
        ),
      ),
    );
  }
}

final b5Tasks = <Task>[
  Task('41. Экран профиля с растягивающейся шапкой', () => const ProfileScroll(), full: true),
  Task('42. Плавающая нижняя шторка (Persistent BottomSheet)', () => const PlayerSheet(), full: true),
  Task('43. Экран с несколькими плавающими кнопками', () => const TwoFabs(), full: true),
  Task('44. Экран настроек с группированными секциями', () => const SettingsScreen(), full: true),
  Task('45. Шапка с кастомной формой выреза', () => const WaveBar(), full: true),
  Task('46. Оформление заказа с закрепленным подвалом', () => const CheckoutScreen(), full: true),
  Task('47. Полноэкранный загрузочный оверлей', () => const LoadingOverlay(), full: true),
  Task('48. Боковое меню с анимацией профиля', () => const DrawerProfileScreen(), full: true),
  Task('49. Экран с вложенными навигаторами', () => const NestedNav(), full: true),
  Task('50. Итоговый экран мобильного банка', () => const BankScreen(), full: true),
];
