import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:mobile_sign_in/repositories/signature/signature_repository.dart';

class SignatureService {
  GetIt _getIt = GetIt.instance;
  late SignatureRepository _signatureRepository;

  SignatureService({SignatureRepository? signatureRepository}) {
    _signatureRepository = signatureRepository ?? _getIt.get<SignatureRepository>();
  }

  Future<String?> saveSignature(String signature) async {
    String data = (await rootBundle.loadString('assets/key/decrypted_device.key'))
        .replaceAll("-----BEGIN PRIVATE KEY-----", "")
        .replaceAll("-----END PRIVATE KEY-----", "")
        .replaceAll("\n", "");
    return _signatureRepository.sign(signature, data);
  }
}
