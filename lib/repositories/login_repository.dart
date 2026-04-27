import '../models/login_model.dart';

class LoginRepository {
  // Kita buat simulasi login tanpa memanggil ApiService
  Future<LoginResponseModel> login(String username, String password) async {
    // Memberikan efek loading selama 1.5 detik agar terlihat seperti proses asli
    await Future.delayed(const Duration(seconds: 2));

    // Ganti 'fista' dan 'admin123' sesuai keinginanmu
    if (username == "fista" && password == "admin123") {
      return LoginResponseModel(
        accessToken: "token_rahasia_fista_12345",
        username: "Nabillatun Nafista",
        email: "nnafista@gmail.com",
      );
    } else {
      // Jika salah, akan dilempar ke LoginFailure di BLoC
      throw "Username atau Password salah! Gunakan username: fista";
    }
  }
}