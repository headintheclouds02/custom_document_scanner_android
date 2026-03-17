import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'document_scanner_plugin_method_channel.dart';

abstract class DocumentScannerPluginPlatform extends PlatformInterface {
  /// Constructs a DocumentScannerPluginPlatform.
  DocumentScannerPluginPlatform() : super(token: _token);

  static final Object _token = Object();

  static DocumentScannerPluginPlatform _instance = MethodChannelDocumentScannerPlugin();

  /// The default instance of [DocumentScannerPluginPlatform] to use.
  ///
  /// Defaults to [MethodChannelDocumentScannerPlugin].
  static DocumentScannerPluginPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [DocumentScannerPluginPlatform] when
  /// they register themselves.
  static set instance(DocumentScannerPluginPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
