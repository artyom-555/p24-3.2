import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';
import '../u.dart';

Widget b11(BuildContext c) {
  var t = 'Выберите отдел';
  return StatefulBuilder(
    builder: (c, s) => Column(mainAxisSize: MainAxisSize.min, children: [
      GestureDetector(
        onTapDown: (d) => s(() => t = ['Одежда', 'Обувь', 'Электроника', 'Книги'][(d.localPosition.dx < 150 ? 0 : 1) + (d.localPosition.dy < 100 ? 0 : 2)]),
        child: SvgPicture.asset('assets/icons/floor.svg', width: 300, height: 200),
      ),
      Text(t, style: const TextStyle(fontSize: 22)),
    ]),
  );
}

Widget b12(BuildContext c) {
  var i = 0;
  return StatefulBuilder(
    builder: (c, s) => Column(mainAxisSize: MainAxisSize.min, children: [
      Lottie.asset('assets/animations/${['cook', 'courier', 'done'][i]}.json', height: 200),
      Row(mainAxisSize: MainAxisSize.min, children: [
        for (var k = 0; k < 3; k++) TextButton(onPressed: () => s(() => i = k), child: Text(['Готовится', 'Курьер в пути', 'Доставлен'][k])),
      ]),
    ]),
  );
}

Widget b13(BuildContext c) {
  var i = 0;
  return StatefulBuilder(
    builder: (c, s) => Scaffold(
      body: Center(child: Text('Вкладка $i')),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: i,
        onTap: (v) => s(() => i = v),
        items: [
          for (var k = 0; k < 3; k++) BottomNavigationBarItem(icon: Lottie.asset('assets/animations/tab.json', width: 32, height: 32, animate: i == k, repeat: false), label: 'Вкладка $k'),
        ],
      ),
    ),
  );
}

Widget b14(BuildContext c) => Stack(alignment: Alignment.center, children: [
      const Text('Поздравляем!', style: TextStyle(fontSize: 32)),
      IgnorePointer(child: Lottie.asset('assets/animations/confetti.json', width: double.infinity, height: double.infinity, fit: BoxFit.cover, repeat: false)),
    ]);

Widget b15(BuildContext c) {
  var col = Colors.red;
  return StatefulBuilder(
    builder: (c, s) => Column(mainAxisSize: MainAxisSize.min, children: [
      Lottie.asset('assets/animations/character.json', height: 200, delegates: LottieDelegates(values: [ValueDelegate.color(const ['**', 'scarf', '**'], value: col)])),
      Row(mainAxisSize: MainAxisSize.min, children: [
        for (final k in [Colors.red, Colors.blue, Colors.green]) TextButton(onPressed: () => s(() => col = k), child: Icon(Icons.circle, color: k)),
      ]),
    ]),
  );
}

Widget b16(BuildContext c) => FutureBuilder<String>(
      future: rootBundle.loadString('assets/icons/chart.svg'),
      builder: (c, s) => s.hasData
          ? SvgPicture.string(s.data!.replaceAll('ACCENT', Theme.of(c).colorScheme.primary.value.toRadixString(16).substring(2)), width: 300)
          : const SizedBox(),
    );

Widget b17(BuildContext c) => Ctl((c, k) {
      final p = PageController();
      p.addListener(() => k.value = p.page! / 2);
      return Column(children: [
        Lottie.asset('assets/animations/like.json', height: 200, controller: k),
        Expanded(child: PageView(controller: p, children: [for (var i = 1; i < 4; i++) Center(child: Text('Страница $i'))])),
      ]);
    });

Widget b18(BuildContext c) => GridView.count(
      crossAxisCount: 3,
      children: [
        for (var i = 0; i < 6; i++)
          SvgPicture.asset('assets/icons/badge.svg', colorFilter: i < 3 ? null : const ColorFilter.mode(Colors.black26, BlendMode.srcIn)),
      ],
    );

Widget b19(BuildContext c) {
  var l = false;
  return StatefulBuilder(
    builder: (c, s) => SizedBox(
      width: 180,
      height: 48,
      child: ElevatedButton(
        onPressed: () => s(() => l = true),
        child: l ? Lottie.asset('assets/animations/spinner.json', height: 32) : const Text('Подтвердить'),
      ),
    ),
  );
}

Widget b20(BuildContext c) => ListView.builder(
      itemCount: 100,
      itemBuilder: (c, i) => ListTile(leading: SvgPicture.asset('assets/icons/badge.svg', width: 40, height: 40), title: Text('Иконка $i')),
    );
