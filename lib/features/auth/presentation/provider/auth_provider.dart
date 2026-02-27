import 'package:care_connect/config/routes/app_routes.dart';
import 'package:flutter/material.dart';
import '../../domain/usecases/verify_otp.dart';

class AuthProvider extends ChangeNotifier {
  final VerifyOtp otpVerify;

  AuthProvider(this.otpVerify);

  String phone = "";
  String countryCode = "+91";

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

  /// FULL PHONE (API READY)
  String get fullPhone => "$countryCode$phone";

  /// VALIDATION
  bool get isValid => phone.length == 10;

  /// OTP API CALL
  Future<void> continuePressed(BuildContext context) async {
    if (!isValid || isLoading) return;

    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);

    isLoading = true;
    notifyListeners();

    try {
      final user = await otpVerify(
        phone: fullPhone, // 🔥 FIXED (now sends +91XXXXXXXXXX)
      );

      token = user.token;

      debugPrint("TOKEN => $token");

      messenger.showSnackBar(
        const SnackBar(content: Text("Login Success")),
      );

      navigator.pushReplacementNamed(AppRoutes.home);
    } catch (e) {
      debugPrint("LOGIN ERROR => $e");

      messenger.showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }

    isLoading = false;
    notifyListeners();
  }
}