class LoginRequestModel {
  final String username;
  final String password;

  LoginRequestModel({required this.username, required this.password});

  Map<String, dynamic> toJson() => {
    'username': username,
    'password': password,
  };
}

class LoginResponseModel {
  final String accessToken;
  final String username;
  final String email;

  LoginResponseModel({
    required this.accessToken,
    required this.username,
    required this.email,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) => LoginResponseModel(
    accessToken: json['accessToken'] ?? '',
    username: json['username'] ?? '',
    email: json['email'] ?? '',
  );
}