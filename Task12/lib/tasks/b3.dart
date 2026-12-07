import 'package:flutter/material.dart';

class AppIcons {
  static const wallet = IconData(0xe800, fontFamily: 'AppIcons');
  static const card = IconData(0xe801, fontFamily: 'AppIcons');
  static const bank = IconData(0xe802, fontFamily: 'AppIcons');
  static const chart = IconData(0xe803, fontFamily: 'AppIcons');
  static const coin = IconData(0xe804, fontFamily: 'AppIcons');
  static const lock = IconData(0xe805, fontFamily: 'AppIcons');
  static const bell = IconData(0xe806, fontFamily: 'AppIcons');
  static const gift = IconData(0xe807, fontFamily: 'AppIcons');
  static const home = IconData(0xe808, fontFamily: 'AppIcons');
  static const user = IconData(0xe809, fontFamily: 'AppIcons');
}

Widget b21(BuildContext c) => Text(
      'Масштаб шрифта: ${MediaQuery.textScalerOf(c).scale(16)}',
      textScaler: MediaQuery.textScalerOf(c),
      style: const TextStyle(fontSize: 16),
    );

Widget b22(BuildContext c) => StreamBuilder<int>(
      stream: Stream.periodic(const Duration(seconds: 1), (i) => 3541 - i),
      builder: (c, s) {
        final t = s.data ?? 3541;
        String p(int v) => v.toString().padLeft(2, '0');
        return Text('${p(t ~/ 3600)}:${p(t % 3600 ~/ 60)}:${p(t % 60)}', style: const TextStyle(fontSize: 56, fontFeatures: [FontFeature.tabularFigures()]));
      },
    );

Widget b23(BuildContext c) => Padding(
      padding: const EdgeInsets.all(16),
      child: Text.rich(TextSpan(children: [
        TextSpan(text: 'В', style: TextStyle(fontSize: 72, height: .8, fontWeight: FontWeight.bold, color: Theme.of(c).colorScheme.primary)),
        const TextSpan(text: ' начале было слово. Текст статьи продолжается обычным шрифтом и переносится на следующие строки под крупной первой буквой, показывая работу буквицы в абзаце.', style: TextStyle(fontSize: 18)),
      ])),
    );

Widget b24(BuildContext c) => const Wrap(spacing: 16, children: [
      Icon(AppIcons.wallet, size: 40),
      Icon(AppIcons.card, size: 40),
      Icon(AppIcons.bank, size: 40),
      Icon(AppIcons.chart, size: 40),
      Icon(AppIcons.coin, size: 40),
      Icon(AppIcons.lock, size: 40),
      Icon(AppIcons.bell, size: 40),
      Icon(AppIcons.gift, size: 40),
      Icon(AppIcons.home, size: 40),
      Icon(AppIcons.user, size: 40),
    ]);

Widget b25(BuildContext c) => const Text('Hello Привет مرحبا 你好', style: TextStyle(fontFamily: 'Brand', fontFamilyFallback: ['Amiri', 'Noto Sans SC'], fontSize: 28));

Widget b26(BuildContext c) => ShaderMask(
      shaderCallback: (r) => const LinearGradient(colors: [Colors.purple, Colors.orange]).createShader(r),
      child: const Text('Градиент', style: TextStyle(fontFamily: 'Brand', fontSize: 56, fontWeight: FontWeight.w700, color: Colors.white)),
    );

Widget b27(BuildContext c) => const Text('PREMIUM CARD', style: TextStyle(fontFamily: 'Brand', fontSize: 28, letterSpacing: 4.0));

Widget b28(BuildContext c) => const Text.rich(
      TextSpan(style: TextStyle(fontSize: 28), children: [
        TextSpan(text: 'Привет ', style: TextStyle(fontFamily: 'PTSans')),
        TextSpan(text: 'Γειά σου', style: TextStyle(fontFamily: 'GFSDidot')),
      ]),
    );

Widget b29(BuildContext c) => const Text('Локальный шрифт без сети', style: TextStyle(fontFamily: 'PTSerif', fontSize: 32));

Widget b30(BuildContext c) {
  var f = 'PTSerif';
  return StatefulBuilder(
    builder: (c, s) => Column(mainAxisSize: MainAxisSize.min, children: [
      Wrap(spacing: 8, children: [
        for (final e in {'Serif': 'PTSerif', 'Sans': 'PTSans', 'Mono': 'PTMono', 'Rounded': 'Varela'}.entries)
          ChoiceChip(label: Text(e.key), selected: f == e.value, onSelected: (_) => s(() => f = e.value)),
      ]),
      Text('Съешь ещё этих мягких булок', style: TextStyle(fontFamily: f, fontSize: 24)),
    ]),
  );
}
