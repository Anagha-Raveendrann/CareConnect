import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  String countryCode = "+91";
  String phone = "";

  bool isLoading = false;

  /// SET COUNTRY CODE
  void setCountryCode(String code) {
    countryCode = code;
    notifyListeners();
  }

  /// SET PHONE NUMBER
  void setPhone(String value) {
    phone = value;
    notifyListeners();
  }

  /// VALIDATION
  bool get isValid => phone.length == 10;

  /// CONTINUE BUTTON ACTION
  Future<void> continuePressed(BuildContext context) async {
    if (!isValid) return;

    isLoading = true;
    notifyListeners();

    try {
      debugPrint("Calling OTP API...");
      debugPrint("Country Code: $countryCode");
      debugPrint("Phone: $phone");

      // TODO: Call your API here using Dio

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login Success (Demo)")),
      );
    } catch (e) {
      debugPrint(e.toString());
    }

    isLoading = false;
    notifyListeners();
  }
}