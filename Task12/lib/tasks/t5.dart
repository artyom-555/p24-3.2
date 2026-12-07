import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vector_graphics/vector_graphics.dart';
import '../gen/assets.gen.dart';
import '../u.dart';

Widget a51(BuildContext c) => Column(mainAxisSize: MainAxisSize.min, children: [
      Assets.images.avatar.image(width: 48, height: 48),
      Assets.icons.appLogo.svg(width: 64, height: 64),
    ]);

class A52 extends StatefulWidget {
  const A52({super.key});
  @override
  State<A52> createState() => _A52();
}

class _A52 extends State<A52> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(const AssetImage('assets/heavy/heavy_background.jpg'), context);
  }

  @override
  Widget build(BuildContext c) => ElevatedButton(
        onPressed: () => Navigator.push(c, MaterialPageRoute(builder: (_) => Scaffold(body: SizedBox.expand(child: Image.asset('assets/heavy/heavy_background.jpg', fit: BoxFit.cover))))),
        child: const Text('Открыть тяжёлый экран'),
      );
}

Widget a53(BuildContext c) => FutureBuilder(
      future: vg.loadPicture(const SvgAssetLoader('assets/icons/app_logo.svg'), null),
      builder: (c, s) => s.hasData ? SvgPicture.asset('assets/icons/app_logo.svg', width: 96) : const CircularProgressIndicator(),
    );

Widget a54(BuildContext c) => info('Настройка в файле build.yaml в корне проекта.\nЗапуск: dart run build_runner build');

Widget a55(BuildContext c) => info('Удалите assets/images/banner.png и выполните dart run build_runner build. Из Assets.images пропадёт banner, и места его использования дадут ошибку компиляции.');
