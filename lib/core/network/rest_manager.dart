import 'package:flutter_mvvm_app/core/network/api_endpoints.dart';
import 'package:flutter_mvvm_app/core/network/result.dart';

mixin RestManager {
  Future<Result> request<T>(
    ApiEndpoints route, {
    String? id,
    dynamic jsonbody,
    String? token,
    String? query,
  });
}