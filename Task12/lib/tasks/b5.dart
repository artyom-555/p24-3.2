import 'dart:io';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:path_drawing/path_drawing.dart';
import '../gen/assets.gen.dart';
import '../u.dart';

Widget b41(BuildContext c) => Column(mainAxisSize: MainAxisSize.min, children: [
      Assets.images.avatar.image(width: 64, height: 64),
      Assets.images.banner.image(width: 200),
      Assets.icons.appLogo.svg(width: 64, height: 64),
    ]);

Widget b42(BuildContext c) {
  return StatefulBuilder(
    builder: (c, s) => Column(mainAxisSize: MainAxisSize.min, children: [
      Image.asset('assets/heavy/big.png', width: 200),
      ElevatedButton(onPressed: () => s(() {}), child: Text('${(imageCache.currentSizeBytes / 1048576).toStringAsFixed(1)} МБ, живых: ${imageCache.liveImageCount}')),
    ]),
  );
}

class B43 extends StatefulWidget {
  const B43({super.key});
  @override
  State<B43> createState() => _B43();
}

class _B43 extends State<B43> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didHaveMemoryPressure() {
    imageCache.clear();
    imageCache.clearLiveImages();
  }

  @override
  Widget build(BuildContext c) => ElevatedButton(
        onPressed: () {
          imageCache.clear();
          imageCache.clearLiveImages();
        },
        child: const Text('Очистить кэш картинок'),
      );
}

class B44 extends StatefulWidget {
  const B44({super.key});
  @override
  State<B44> createState() => _B44();
}

class _B44 extends State<B44> {
  int n = 0;
  bool st = false;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (st) return;
    st = true;
    for (final p in [
      for (var i = 0; i < 10; i++) 'assets/gallery/g$i.jpg',
      'assets/images/banner.png',
      'assets/images/avatar.png',
      'assets/images/parallax.jpg',
      'assets/images/before.png',
      'assets/images/after.png',
    ]) {
      precacheImage(AssetImage(p), context).then((_) => setState(() => n++));
    }
  }

  @override
  Widget build(BuildContext c) => Column(mainAxisSize: MainAxisSize.min, children: [
        SizedBox(width: 250, child: LinearProgressIndicator(value: n / 15)),
        Text('$n / 15'),
      ]);
}

Widget b45(BuildContext c) => Column(mainAxisSize: MainAxisSize.min, children: [
      Image.asset('assets/logo.png', package: 'shared_ui'),
      const Text('Шрифт из пакета', style: TextStyle(fontFamily: 'UiKit', package: 'shared_ui', fontSize: 28)),
    ]);

Widget b46(BuildContext c) => info('Скрипт: tool/check_size.dart\nЗапуск: dart run tool/check_size.dart');

Widget b47(BuildContext c) => Image.asset('assets/heavy/big.png', cacheWidth: (MediaQuery.sizeOf(c).width * MediaQuery.devicePixelRatioOf(c)).round());

Future<bool> lowRam() async {
  try {
    final l = (await File('/proc/meminfo').readAsLines()).first;
    return int.parse(RegExp(r'\d+').stringMatch(l)!) < 3 * 1024 * 1024;
  } catch (e) {
    return false;
  }
}

Widget b48(BuildContext c) => FutureBuilder<bool>(
      future: lowRam(),
      builder: (c, s) => Lottie.asset('assets/animations/spinner.json', animate: s.data == false, height: 150),
    );

const ps = [
  'M12 2L22 22H2Z', 'M3 3H21V21H3Z', 'M12 2L15 9H22L16 14L18 22L12 17L6 22L8 14L2 9H9Z', 'M12 21L3 12A5 5 0 0 1 12 6A5 5 0 0 1 21 12Z',
  'M2 12H22M12 2V22', 'M4 4L20 20M20 4L4 20', 'M3 12L10 19L21 5', 'M12 2L22 12L12 22L2 12Z', 'M2 7H22V17H2Z M2 11H22', 'M12 3A9 9 0 1 0 12 21A9 9 0 1 0 12 3Z',
  'M3 21V10L12 3L21 10V21Z', 'M4 6H20M4 12H20M4 18H20', 'M5 12H19M13 6L19 12L13 18', 'M12 2V14M7 9L12 14L17 9M4 20H20', 'M12 22V10M7 15L12 10L17 15M4 4H20',
  'M6 3H18V21H6Z M9 7H15', 'M2 12L8 6V18Z M10 8Q15 12 10 16', 'M12 3V12L18 15M12 3A9 9 0 1 0 12 21A9 9 0 1 0 12 3', 'M3 20L9 8L14 16L17 11L21 20Z', 'M12 2C7 8 5 12 12 22C19 12 17 8 12 2Z',
];

class P extends CustomPainter {
  final String d;
  P(this.d);
  @override
  void paint(Canvas c, Size s) {
    c.scale(s.width / 24);
    c.drawPath(parseSvgPathData(d), Paint()..style = PaintingStyle.stroke..strokeWidth = 2..color = Colors.deepPurple);
  }

  @override
  bool shouldRepaint(P o) => false;
}

Widget b49(BuildContext c) => GridView.count(crossAxisCount: 5, children: [for (final d in ps) CustomPaint(painter: P(d))]);

Widget b50(BuildContext c) => info('Аудит дублей и плотностей: dart run tool/audit.dart

Белые мигания и режим «В самолете» проверяются вручную: пройдите первые три экрана и повторите в Airplane Mode.');
