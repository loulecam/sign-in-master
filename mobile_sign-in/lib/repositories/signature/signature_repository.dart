import 'package:flutter/services.dart';

class SignatureRepository {
  static const platform = MethodChannel('com.example.mobile_sign_in/signature');

  Future<String?> sign(String hash, String sharedKey) async {
    try {
      final data = await platform.invokeMethod('encrypt', <String, String>{
        'hash': hash,
        'key': sharedKey,
      });
      print(data);
      return String.fromCharCodes(data);
    } on PlatformException catch (e) {
      return 'Failed to sign: ${e.message}';
    }
  }
}
// Client side tls authentication