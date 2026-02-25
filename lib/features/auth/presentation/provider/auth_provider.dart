import 'package:care_connect/config/routes/app_routes.dart';
import 'package:flutter/material.dart';
import '../../domain/usecases/verify_otp.dart';

class AuthProvider extends ChangeNotifier {
  final VerifyOtp verifyOtp;

  AuthProvider(this.verifyOtp);

  String countryCode = "+91";
  String phone = "";

  bool isLoading = false;
  String? token;

  /// SET PHONE
  void setPhone(String value) {
    phone = value.trim();
    notifyListeners();
  }

  /// SET COUNTRY CODE
  void setCountryCode(String code) {
    countryCode = code;
    notifyListeners();
  }

  /// VALIDATION
  bool get isValid => phone.length == 10;

  /// OTP API CALL
  Future<void> continuePressed(BuildContext context) async {
    if (!isValid) return;

    // Capture navigator and messenger before async gap
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);

    isLoading = true;
    notifyListeners();

    try {
      final user = await verifyOtp(
        phone: phone,
        countryCode: countryCode,
      );

      token = user.token;

      debugPrint("TOKEN => $token");

      messenger.showSnackBar(
        const SnackBar(content: Text("Login Success")),
      );

      /// Navigate Home
      navigator.pushReplacementNamed(AppRoutes.home);

    } catch (e) {
      debugPrint(e.toString());

      messenger.showSnackBar(
        const SnackBar(content: Text("Login Failed")),
      );
    }

    isLoading = false;
    notifyListeners();
  }
}