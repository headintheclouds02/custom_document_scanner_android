import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'document_scanner_plugin_platform_interface.dart';

/// An implementation of [DocumentScannerPluginPlatform] that uses method channels.
class MethodChannelDocumentScannerPlugin extends DocumentScannerPluginPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('document_scanner_plugin');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>(
      'getPlatformVersion',
    );
    return version;
  }
}
