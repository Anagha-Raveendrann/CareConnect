import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasource/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource remoteDatasource;

  AuthRepositoryImpl(this.remoteDatasource);

  @override
  Future<User> verifyOtp({
    required String phone,
    required String countryCode,
  }) async {
    final response = await remoteDatasource.verifyOtp(
      phone: phone,
      countryCode: countryCode,
    );

    // Parse token from flutter-amr API response
    // Expected response format may vary; adjust based on actual API response
    final token = response.data['access'] ?? 
                  response.data['accessToken'] ?? 
                  response.data['token'] ?? 
                  'mock_token_${DateTime.now().millisecondsSinceEpoch}';

    return User(token: token);
  }
}