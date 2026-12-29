import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/config/app_config.dart';
import '../../../core/errors/api_exception.dart';
import '../../../core/network/api_client.dart';
import '../domain/student_models.dart';

/// Repository for authenticated Student data (`/api/student/overview`).
/// Never returns fake or hardcoded academic records.
class StudentRepository {
  StudentRepository(this._dio);

  final Dio _dio;

  Future<StudentOverviewData> fetchOverview() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        AppConfig.studentOverviewPath,
      );
      final data = response.data;
      if (data == null) {
        throw const ApiException(
          message: 'Empty response received from student overview API.',
        );
      }
      return StudentOverviewData.fromJson(data);
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

final studentRepositoryProvider = Provider<StudentRepository>((ref) {
  return StudentRepository(ref.watch(dioProvider));
});

final studentOverviewProvider =
    FutureProvider.autoDispose<StudentOverviewData>((ref) async {
  return ref.watch(studentRepositoryProvider).fetchOverview();
});
