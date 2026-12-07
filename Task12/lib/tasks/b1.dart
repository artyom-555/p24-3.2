import 'package:flutter/material.dart';
import 'package:flutter_blurhash/flutter_blurhash.dart';
import '../u.dart';

class CacheService {
  static final i = CacheService._();
  CacheService._();
  Future<void> warm(BuildContext c) => Future.wait([
        for (var k = 0; k < 10; k++) precacheImage(AssetImage('assets/gallery/g$k.jpg'), c),
      ]);
}

Widget b01(BuildContext c) => Stack(children: [
      Image.asset('assets/images/banner.png', width: double.infinity, height: 160, fit: BoxFit.cover),
      const Positioned(left: 16, bottom: 16, child: Text('Скидка 50%', style: TextStyle(color: Colors.white, fontSize: 28))),
    ]);

Widget b02(BuildContext c) => GridView.count(
      crossAxisCount: 2,
      children: [for (var i = 0; i < 10; i++) Image.asset('assets/gallery/g$i.jpg', fit: BoxFit.cover, cacheHeight: 150)],
    );

Widget b03(BuildContext c) => SizedBox(
      width: 300,
      height: 300,
      child: Stack(fit: StackFit.expand, children: [
        const BlurHash(hash: 'LEHV6nWB2yk8pyo0adR*.7kCMdnj'),
        Image.asset(
          'assets/heavy/big.png',
          fit: BoxFit.cover,
          frameBuilder: (c, ch, f, s) => AnimatedOpacity(opacity: f == null ? 0 : 1, duration: const Duration(milliseconds: 500), child: ch),
        ),
      ]),
    );

Widget b04(BuildContext c) => Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Theme.of(c).colorScheme.primary, width: 4),
        image: const DecorationImage(image: AssetImage('assets/images/avatar.png'), fit: BoxFit.cover),
      ),
    );

Widget b05(BuildContext c) => Container(
      decoration: const BoxDecoration(image: DecorationImage(image: AssetImage('assets/images/tile.png'), repeat: ImageRepeat.repeat)),
    );

Widget b06(BuildContext c) => Row(mainAxisSize: MainAxisSize.min, children: [
      for (final n in ['banner', 'test', 'avatar']) Image.asset('assets/webp/$n.webp', width: 100),
    ]);

Widget b07(BuildContext c) => Column(mainAxisSize: MainAxisSize.min, children: [
      ValueListenableBuilder<ThemeMode>(
        valueListenable: themeMode,
        builder: (c, m, _) => Switch(value: m == ThemeMode.dark, onChanged: (v) => themeMode.value = v ? ThemeMode.dark : ThemeMode.light),
      ),
      Image.asset(Theme.of(c).brightness == Brightness.dark ? 'assets/images/logo_dark.png' : 'assets/images/logo_light.png'),
    ]);

Widget b08(BuildContext c) => CustomScrollView(slivers: [
      SliverAppBar(
        expandedHeight: 250,
        pinned: true,
        flexibleSpace: FlexibleSpaceBar(
          collapseMode: CollapseMode.parallax,
          background: Image.asset('assets/images/parallax.jpg', fit: BoxFit.cover),
        ),
      ),
      SliverList(delegate: SliverChildBuilderDelegate((c, i) => ListTile(title: Text('Элемент $i')), childCount: 30)),
    ]);

Widget b09(BuildContext c) {
  var v = .5;
  return StatefulBuilder(
    builder: (c, s) => Column(mainAxisSize: MainAxisSize.min, children: [
      Stack(children: [
        Image.asset('assets/images/after.png', width: 300, height: 200, fit: BoxFit.cover),
        ClipRect(child: Align(alignment: Alignment.centerLeft, widthFactor: v, child: Image.asset('assets/images/before.png', width: 300, height: 200, fit: BoxFit.cover))),
      ]),
      Slider(value: v, onChanged: (x) => s(() => v = x)),
    ]),
  );
}

Widget b10(BuildContext c) => FutureBuilder<void>(
      future: CacheService.i.warm(c),
      builder: (c, s) => Text(s.connectionState == ConnectionState.done ? '10 ассетов в кэше' : 'Прогрев...'),
    );
