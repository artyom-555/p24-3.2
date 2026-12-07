import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Assets {
  Assets._();
  static const images = $AssetsImagesGen();
  static const icons = $AssetsIconsGen();
}

class $AssetsImagesGen {
  const $AssetsImagesGen();
  AssetGenImage get avatar => const AssetGenImage('assets/images/avatar.png');
  AssetGenImage get banner => const AssetGenImage('assets/images/banner.png');
  AssetGenImage get test => const AssetGenImage('assets/images/test.png');
}

class $AssetsIconsGen {
  const $AssetsIconsGen();
  SvgGenImage get appLogo => const SvgGenImage('assets/icons/app_logo.svg');
}

class AssetGenImage {
  const AssetGenImage(this.path);
  final String path;
  Image image({double? width, double? height, BoxFit? fit}) =>
      Image.asset(path, width: width, height: height, fit: fit);
}

class SvgGenImage {
  const SvgGenImage(this.path);
  final String path;
  SvgPicture svg({double? width, double? height}) =>
      SvgPicture.asset(path, width: width, height: height);
}
