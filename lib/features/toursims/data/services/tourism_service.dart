import 'package:dio/dio.dart';
import 'package:mahe/core/services/api_services.dart';
import 'package:mahe/core/utils/urls/api_end_points.dart';

class TourismService {
  Future<Response> getTourismPlaces() async {
    final response = await ApiServices.get(ApiEndpoints.getTourismPlaces);
    return response;
  }

  Future<Response> getTourismDetails({required int id}) async {
    final response = await ApiServices.get(
      "${ApiEndpoints.getTourismPlaces}/$id",
    );
    return response;
  }

  Future<Response> getFilteredByArea({
    required int areaId,
    required int page,
    required int limit,
  }) async {
    final response = await ApiServices.get(
      '${ApiEndpoints.getTourismPlaces}?page=$page&limit=$limit&q=&area_id=$areaId',
    );
    return response;
  }
}
