import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class VerifyOtp {
  final AuthRepository repository;

  VerifyOtp(this.repository);

  Future<User> call({
    required String phone,
    required String countryCode,
  }) {
    return repository.verifyOtp(
      phone: phone,
      countryCode: countryCode,
    );
  }
}