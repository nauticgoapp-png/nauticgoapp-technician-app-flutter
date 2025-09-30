import 'package:crypto/crypto.dart';
import 'dart:convert';

String generateToken(String userId) {
  var bytes = utf8.encode(userId + DateTime.now().toString());
  var digest = sha256.convert(bytes);
  print("crypto hash======>$digest");
  return digest.toString();
}