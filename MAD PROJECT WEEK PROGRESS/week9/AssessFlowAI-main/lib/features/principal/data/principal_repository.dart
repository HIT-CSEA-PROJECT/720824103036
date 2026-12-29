import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/config/app_config.dart';
import '../../../core/errors/api_exception.dart';
import '../../../core/network/api_client.dart';
import '../domain/principal_models.dart';

/// Repository for Principal read-only analytics and server-mediated Gemini AI.
/// Never generates fake data or fake AI responses.
class PrincipalRepository {
  PrincipalRepository(this._dio);

  final Dio _dio;

  Future<PrincipalOverviewData> fetchOverview() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        AppConfig.principalOverviewPath,
      );
      final data = response.data;
      if (data == null) {
        throw const ApiException(
          message: 'Empty response received from institutional analytics API.',
        );
      }
      return PrincipalOverviewData.fromJson(data);
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }

  Future<String> askAi(String prompt) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        AppConfig.principalAiPath,
        data: {'prompt': prompt.trim()},
      );
      final data = response.data;
      final reply = data?['reply']?.toString().trim() ?? '';
      if (reply.isEmpty) {
        throw ApiException(
          message: data?['error']?.toString() ??
              'AI assistant returned an empty response.',
        );
      }
      return reply;
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

final principalRepositoryProvider = Provider<PrincipalRepository>((ref) {
  return PrincipalRepository(ref.watch(dioProvider));
});
