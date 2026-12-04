import 'package:flutter/material.dart';
import 'gen/assets.gen.dart';

class AssetsView extends StatelessWidget {
  const AssetsView({super.key});
  @override
  Widget build(BuildContext context) => Image(image: Assets.images.logo.provider());
}
