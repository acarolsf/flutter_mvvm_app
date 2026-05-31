import 'package:flutter_mvvm_app/core/network/api_endpoints.dart';
import 'package:flutter_mvvm_app/core/network/rest_manager.dart';
import 'package:flutter_mvvm_app/core/network/result.dart';
import 'package:http/http.dart' as http;

class RestManagerImpl with RestManager {
  http.Client client = http.Client();

  @override
  Future<Result> request<T>(
    ApiEndpoints route, {
    String? id,
    dynamic jsonbody,
    String? token,
    String? query,
  }) async {
   //
  }

}
