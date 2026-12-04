import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class PlatformService {
  static const _channel = MethodChannel('example/platform');

  Future<String?> readNativeValue() async {
    if (kIsWeb) return null;
    return _channel.invokeMethod<String>('readValue');
  }
}
