import 'dart:convert';

class JwtHelper {
  static Map<String, dynamic> decodePayload(String token) {
    final parts = token.split('.');
    if (parts.length != 3) throw Exception("Invalid token");

    final payload = base64Url.normalize(parts[1]);
    final payloadMap = json.decode(utf8.decode(base64Url.decode(payload)));

    if (payloadMap is! Map<String, dynamic>) {
      throw Exception("Invalid payload");
    }
    return payloadMap;
  }

  static bool isExpired(String token) {
    try {
      final payload = decodePayload(token);
      final exp = payload['exp'];
      final expiryDate = DateTime.fromMillisecondsSinceEpoch(exp * 1000);
      // if(expiryDate.toString() == '2025-09-20 12:33:31.000'){
      //   print("expiryDate: $expiryDate");
      // }
      return DateTime.now().isAfter(expiryDate);
    } catch (_) {
      return true;
    }
  }
}