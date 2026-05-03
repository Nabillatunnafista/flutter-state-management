import 'package:dio/dio.dart';
import '../models/portofolio_model.dart';
import '../utils/constant.dart';

class PortofolioRepository {
  final Dio _dio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));

  Future<PortofolioData> fetchPortfolio() async {
    try {
      final response = await _dio.get(
        '${AppConstants.baseUrl}${AppConstants.portofolioEndpoint}',
      );

      if (response.statusCode == 200 && response.data['success'] == true) {
        return PortofolioData.fromJson(response.data['data']);
      }
      throw 'Gagal mengambil data dari server.';
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw 'Koneksi timeout. Periksa server Laravel.';
      }
      if (e.type == DioExceptionType.connectionError) {
        throw 'Tidak dapat terhubung ke server. Pastikan IP di constant.dart sudah benar.';
      }
      throw e.response?.data?['message'] ?? 'Terjadi kesalahan koneksi.';
    } catch (e) {
      rethrow;
    }
  }
}