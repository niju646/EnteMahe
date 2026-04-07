import 'package:dio/dio.dart';
import 'package:mahe/core/services/api_services.dart';
import 'package:mahe/core/utils/urls/api_end_points.dart';

class ClassifiedService {
  Future<Response> getClassifiedCategory() async {
    final response = await ApiServices.get(ApiEndpoints.getClassifiedCategory);
    return response;
  }
}
