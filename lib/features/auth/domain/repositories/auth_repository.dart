import '../entities/user.dart';

abstract class AuthRepository {
  Future<User> verifyOtp({
    required String phone,
    required String countryCode,
  });
}