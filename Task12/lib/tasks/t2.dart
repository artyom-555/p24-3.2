import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';
import '../u.dart';

Widget a21(BuildContext c) => SvgPicture.asset('assets/icons/app_logo.svg', width: 64, height: 64, semanticsLabel: 'Логотип');

Widget a22(BuildContext c) {
  var d = false;
  return StatefulBuilder(
    builder: (c, s) => Container(
      color: d ? Colors.black : Colors.white,
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Switch(value: d, onChanged: (v) => s(() => d = v)),
        SvgPicture.asset('assets/icons/app_logo.svg', width: 64, height: 64, colorFilter: ColorFilter.mode(d ? Colors.white : Colors.black, BlendMode.srcIn)),
      ]),
    ),
  );
}

Widget a23(BuildContext c) => Lottie.asset('assets/animations/spinner.json', repeat: true, width: 150);

Widget a24(BuildContext c) => Ctl((c, k) => InkWell(
      onTap: () => k..reset()..forward(),
      child: Lottie.asset('assets/animations/like.json', width: 150, controller: k, onLoaded: (x) => k.duration = x.duration),
    ));

Widget a25(BuildContext c) => Ctl((c, k) => Column(mainAxisSize: MainAxisSize.min, children: [
      Lottie.asset('assets/animations/like.json', height: 200, controller: k),
      AnimatedBuilder(animation: k, builder: (c, _) => Slider(value: k.value, onChanged: (v) => k.value = v)),
    ]));
