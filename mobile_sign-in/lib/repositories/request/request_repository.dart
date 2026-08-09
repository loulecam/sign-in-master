import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:http/io_client.dart';

abstract class RequestRepository {
  Future<RequestRepositoryGetHashResponse> getHash();
  Future<bool> sendSignedHash(String signature);
}

class LiveRequestRepository implements RequestRepository {
  IOClient? _client;
  late String _apiBaseUrl;

  LiveRequestRepository(String apiBaseUrl) {
    _apiBaseUrl = apiBaseUrl;
    init();
  }

  Future<void> init() async {
    SecurityContext _context = SecurityContext.defaultContext;
    ByteData data = await rootBundle.load('assets/key/device.pfx');
    _context.useCertificateChainBytes(data.buffer.asUint8List(), password: "1234");
    _context.usePrivateKeyBytes(data.buffer.asUint8List(), password: "1234");

    final httpClient = HttpClient(context: _context);
    _client = IOClient(httpClient);
  }

  @override
  Future<RequestRepositoryGetHashResponse> getHash() async {
    print("Getting hash");
    if (_client == null) {
      return Future.value(RequestRepositoryGetHashError());
    } else {
      try {
        final response = await _client!.get(Uri.parse('$_apiBaseUrl/getHash/1'));
        print(response.body);
        final hash = jsonDecode(response.body)["hash"];
        if ((hash as List<dynamic>).length != 0) {
          return RequestRepositoryGetHashSuccess(hash[0]);
        }
        return RequestRepositoryGetHashSuccess(null);
      } catch (e) {
        print(e);
        return RequestRepositoryGetHashError();
      }
    }
  }

  @override
  Future<bool> sendSignedHash(String signedHash) async {
    ByteData chain = await rootBundle.load('assets/key/chain.pem');
    ByteData cert = await rootBundle.load('assets/key/device.crt');

    if (_client == null) {
      return Future.value(false);
    } else {
      print(jsonEncode({
        "signed_hash": signedHash,
        "chain_cert": _getStringFromBytes(chain),
        "sig_cert": _getStringFromBytes(cert),
        "id": "1"
      }));
      try {
        final response = await _client!.post(Uri.parse('$_apiBaseUrl/postHash'),
            body: jsonEncode({
              "signed_hash": signedHash,
              "chain_cert": _getStringFromBytes(chain),
              "sig_cert": _getStringFromBytes(cert),
              "id": "1"
            }),
            headers: {
              "Content-Type": "application/json",
            });
        print(response.body);
        return response.statusCode == 200;
      } catch (e) {
        print(e);
        return false;
      }
    }
  }

  String _getStringFromBytes(ByteData data) {
    final buffer = data.buffer;
    var list = buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
    return utf8.decode(list);
  }
}

sealed class RequestRepositoryGetHashResponse {}

class RequestRepositoryGetHashSuccess extends RequestRepositoryGetHashResponse {
  final String? hash;

  RequestRepositoryGetHashSuccess(this.hash);
}

class RequestRepositoryGetHashError extends RequestRepositoryGetHashResponse {}