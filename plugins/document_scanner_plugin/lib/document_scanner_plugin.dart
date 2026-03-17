import 'package:flutter/services.dart';

class DocumentScannerPlugin {

  static const MethodChannel _channel =
  MethodChannel('document_scanner');

  static Future<String?> openScanner() async {
    final result = await _channel.invokeMethod<String>('openScanner');
    return result;
  }

}