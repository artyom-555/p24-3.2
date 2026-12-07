import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../u.dart';

Widget a31(BuildContext c) => const Column(mainAxisSize: MainAxisSize.min, children: [
      Text('Light', style: TextStyle(fontFamily: 'Brand', fontWeight: FontWeight.w300, fontSize: 28)),
      Text('Regular', style: TextStyle(fontFamily: 'Brand', fontWeight: FontWeight.w400, fontSize: 28)),
      Text('Bold', style: TextStyle(fontFamily: 'Brand', fontWeight: FontWeight.w700, fontSize: 28)),
      Text('Italic', style: TextStyle(fontFamily: 'Brand', fontStyle: FontStyle.italic, fontSize: 28)),
    ]);

Widget a32(BuildContext c) => Row(mainAxisSize: MainAxisSize.min, children: [
      for (var i = 0; i < 5; i++) Icon(IconData(0xe800 + i, fontFamily: 'MyIcons'), size: 48),
    ]);

Widget a33(BuildContext c) => const Text('Редкие символы: ∰ ⌘ ☯', style: TextStyle(fontFamilyFallback: ['Roboto', 'Arial'], fontSize: 24));

Widget a34(BuildContext c) => Column(mainAxisSize: MainAxisSize.min, children: [
      for (final f in ['Brand', 'PTSerif', 'PTMono', 'Varela']) ElevatedButton(onPressed: () => c.read<FontModel>().set(f), child: Text(f)),
      const Text('Пример текста интерфейса', style: TextStyle(fontSize: 22)),
    ]);

Widget a35(BuildContext c) => StreamBuilder<int>(
      stream: Stream.periodic(const Duration(seconds: 1), (i) => i),
      builder: (c, s) => Text(
        '0${Duration(seconds: s.data ?? 0).toString().split('.').first}',
        style: const TextStyle(fontSize: 56, fontFeatures: [FontFeature.tabularFigures()]),
      ),
    );
