import 'package:flutter/material.dart';

Widget a11(BuildContext c) => Image.asset('assets/images/test.png');

Widget a12(BuildContext c) => FutureBuilder<AssetBundleImageKey>(
      future: const AssetImage('assets/images/test.png').obtainKey(createLocalImageConfiguration(c)),
      builder: (c, s) {
        if (s.hasData) debugPrint('${s.data!.name} scale=${s.data!.scale}');
        return Text(s.hasData ? '${s.data!.name}\nscale ${s.data!.scale}\nDPR ${MediaQuery.devicePixelRatioOf(c)}' : '...');
      },
    );

Widget a13(BuildContext c) {
  var on = true;
  return StatefulBuilder(
    builder: (c, s) => Column(children: [
      Image.asset('assets/heavy/big.png', width: 50, height: 50, cacheWidth: on ? 100 : null),
      SwitchListTile(
        value: on,
        title: const Text('cacheWidth'),
        onChanged: (v) {
          imageCache.clear();
          s(() => on = v);
        },
      ),
      ElevatedButton(onPressed: () => s(() {}), child: Text('Кэш: ${imageCache.currentSizeBytes} Б')),
    ]),
  );
}

Widget a14(BuildContext c) => const CircleAvatar(radius: 60, backgroundImage: AssetImage('assets/images/avatar.png'));

Widget a15(BuildContext c) => Image.asset(
      'assets/images/nofile.png',
      errorBuilder: (c, e, s) => const Icon(Icons.broken_image, size: 80, color: Colors.grey),
    );
