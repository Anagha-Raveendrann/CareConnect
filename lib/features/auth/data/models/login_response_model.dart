class LoginResponseModel {
  final String access;

  LoginResponseModel({required this.access});

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      access: json['access'] ?? '',
    );
  }
}