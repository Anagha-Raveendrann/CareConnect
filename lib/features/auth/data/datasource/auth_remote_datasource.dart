 import 'package:care_connect/core/network/dio_client.dart';
import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';


class AuthRemoteDatasource {
  final Dio dio;

  AuthRemoteDatasource({Dio? dio}) : dio = dio ?? ApiClient().dio;

  Future<Response> verifyOtp({
    required String phone,
  }) async {
    try {
      final response = await dio.post(
        ApiConstants.otpVerify,
        data: {
          "phone": phone,
        },
      );

      return response;
    } on DioException catch (e) {
      throw Exception(e.response?.data ?? "API Error");
    }
  }
}