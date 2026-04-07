import 'package:dio/dio.dart';
import 'package:mahe/core/services/api_services.dart';
import 'package:mahe/core/utils/urls/api_end_points.dart';

class HomeServices {
  Future<Response> getBanner({required String type1}) async {
    final response = await ApiServices.get(
      '${ApiEndpoints.getBanner}?type=$type1',
    );
    return response;
  }

  //get stores
  Future<Response> getStores() async {
    final response = await ApiServices.get(ApiEndpoints.getStores);
    return response;
  }

  //get classifieds
  Future<Response> getClassifieds() async {
    final response = await ApiServices.get(ApiEndpoints.getClassifieds);
    return response;
  }

  //get Tourism
  Future<Response> getTourism() async {
    final response = await ApiServices.get(ApiEndpoints.getTourism);
    return response;
  }

  //get vehicles
  Future<Response> getVehicles() async {
    final response = await ApiServices.get(ApiEndpoints.getVehicles);
    return response;
  }
}
