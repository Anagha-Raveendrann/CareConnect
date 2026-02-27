import 'package:flutter/foundation.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasource/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource remoteDatasource;

  AuthRepositoryImpl(this.remoteDatasource);

  @override
  Future<User> verifyOtp({
    required String phone,
  }) async {
    final response = await remoteDatasource.verifyOtp(
      phone: phone,
    );

    debugPrint("API RESPONSE => ${response.data}");

    final data = response.data;

    if (data == null) {
      throw Exception("Empty response from server");
    }

    /// Handles both:
    /// { access: "token" }
    /// OR
    /// { data: { access: "token" } }
    String token = '';

    if (data is Map<String, dynamic>) {
      if (data.containsKey('data') && data['data'] is Map) {
        token = data['data']['access']?.toString() ?? '';
      } else {
        token = data['access']?.toString() ?? '';
      }
    }

    if (token.isEmpty) {
      throw Exception("Token not found in response");
    }

    return User(token: token);
  }
}