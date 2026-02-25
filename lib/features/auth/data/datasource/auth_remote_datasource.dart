import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/constants/api_constants.dart';

class AuthRemoteDatasource {
  // Call OTP verification API with phone number and OTP
  Future<Response> verifyOtp({
    required String phone,
    required String countryCode,
  }) async {
    // For the flutter-amr API, prepare form data for VerifyOTP endpoint
    final formData = FormData.fromMap({
      "phno": phone,  // API expects 'phno' parameter
      "otp": "1234", // In real implementation, get OTP from user input
    });

    return await ApiClient().dio.post(
      ApiConstants.otpVerify,
      data : formData,
      
    );
  }
}