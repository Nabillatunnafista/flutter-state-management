import 'package:dio/dio.dart';
import '../models/login_model.dart';
import '../utils/constant.dart';

class ApiService {
  final Dio _dio = Dio();

  Future<LoginResponseModel> login(LoginRequestModel request) async {
    try {
      final response = await _dio.post(
        '${AppConstants.baseUrl}/auth/login',
        data: request.toJson(),
      );
      return LoginResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw e.response?.data['message'] ?? "Terjadi kesalahan koneksi";
    }
  }
}