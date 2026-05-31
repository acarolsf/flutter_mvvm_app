import 'dart:typed_data';
import 'package:http/http.dart' as http;

class FullResponse {
  /// The original HTTP URL response with headers and other relevant info.
  final http.Response response;

  /// The original data.
  Uint8List? get data => response.bodyBytes;

  /// The HTTP response status code.
  int get statusCode => response.statusCode;

}
