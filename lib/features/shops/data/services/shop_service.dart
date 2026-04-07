import 'package:dio/dio.dart';
import 'package:mahe/core/services/api_services.dart';
import 'package:mahe/core/utils/urls/api_end_points.dart';

class ShopService {
  Future<Response> getAreas() async {
    final response = await ApiServices.get(ApiEndpoints.getAreas);
    return response;
  }

  Future<Response> getShops({required int page, required int limit}) async {
    final url = "${ApiEndpoints.getStores}?page=$page&limit=$limit";
    return await ApiServices.get(url);
  }

  Future<Response> getCategories() async {
    final respone = await ApiServices.get(ApiEndpoints.getCategories);
    return respone;
  }

  Future<Response> getShopDetails({required int id}) async {
    final response = await ApiServices.get(
      '${ApiEndpoints.getShopDetails}/$id',
    );
    return response;
  }

  Future<Response> getFilteredByArea({
    required int areaId,
    required int page,
    required int limit,
  }) async {
    final response = await ApiServices.get(
      '${ApiEndpoints.getFilterdByArea}?page=$page&limit=$limit&q=&area_id=$areaId',
    );
    return response;
  }
}
