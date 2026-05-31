// lib/features/auth/data/datasources/auth_remote_datasource.dart
import 'package:flutter_mvvm_app/core/network/api_endpoints.dart';
import 'package:flutter_mvvm_app/core/network/full_response.dart';
import 'package:flutter_mvvm_app/core/network/rest_manager.dart';
import 'package:flutter_mvvm_app/features/auth/data/models/auth_model.dart';

// Interface do datasource (Open/Closed: aberto para extensão, fechado para modificação)
abstract class AuthRemoteDataSource {
  Future<AuthModel> signIn({required String email, required String password});
  Future<AuthModel> signUp({
    required String name,
    required String email,
    required String password,
  });
  Future<void> signOut({ String? token});
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final RestManager rest;

  AuthRemoteDataSourceImpl(this.rest);

  @override
  Future<AuthModel> signIn(
      {required String email, required String password}) async {
    final result = await rest.request(
      ApiEndpoints.login,
      jsonbody: {'email': email, 'password': password},
    );

    if (result.isFailure) throw Exception('invalid_credentials');

    FullResponse response = result.success;

    return response.decode(AuthModel.fromJson);
  }

  @override
  Future<void> signOut({ String? token}) async {
    if (token == null) throw Exception('no_token');
    await rest.request(ApiEndpoints.logout, token: token);
  }

  @override
  Future<AuthModel> signUp(
      {required String name,
      required String email,
      required String password}) async {
    final result = await rest.request(
      ApiEndpoints.register,
      jsonbody: {'name': name, 'email': email, 'password': password},
    );

    if (result.isFailure) {
      final status = result.failure.statusCode;
      if (status == 409) {
        throw Exception('email_already_in_use');
      }
      throw Exception('server_error');
    }

    FullResponse response = result.success;

    return response.decode(AuthModel.fromJson);
  }
}
