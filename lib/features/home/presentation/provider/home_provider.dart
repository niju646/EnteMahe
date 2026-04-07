import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:mahe/features/home/data/model/classified_model.dart';
import 'package:mahe/features/home/data/model/store_model.dart';
import 'package:mahe/features/home/data/model/tourism_model.dart';
import 'package:mahe/features/home/data/model/vehicle_model.dart';
import 'package:mahe/features/home/data/services/home_services.dart';

class HomeProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<StoreModel> _stores = [];
  List<StoreModel> get stores => _stores;

  List<ClassifiedModel> _classifieds = [];
  List<ClassifiedModel> get classifieds => _classifieds;

  List<TourismModel> _tourism = [];
  List<TourismModel> get tourism => _tourism;

  List<VehicleModel> _vehicles = [];
  List<VehicleModel> get vehicles => _vehicles;

  List<Map<String, dynamic>> banners = [];

  Future<void> getBanner({required String type1}) async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await HomeServices().getBanner(type1: type1);
      if (response.statusCode == 200 || response.statusCode == 201) {
        log(response.data.toString());
        banners = List<Map<String, dynamic>>.from(response.data['banners']);
      }
    } catch (e) {
      log(e.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  //get stores
  Future<void> getStores() async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await HomeServices().getStores();
      if (response.statusCode == 200 || response.statusCode == 201) {
        log(response.data.toString());
        final data = response.data['data'];
        final fetched = (data as List)
            .map((e) => StoreModel.fromJson(e))
            .toList();
        _stores = fetched;
        log("successfully fetched");
      }
    } catch (e) {
      log(e.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  //get classifieds
  Future<void> getClassifieds() async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await HomeServices().getClassifieds();
      if (response.statusCode == 200 || response.statusCode == 201) {
        log(response.data.toString());
        final data = response.data['data'];
        final fetched = (data as List)
            .map((e) => ClassifiedModel.fromJson(e))
            .toList();
        _classifieds = fetched;
        log("successfully fetched");
      }
    } catch (e) {
      log(e.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getTourism() async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await HomeServices().getTourism();
      if (response.statusCode == 200 || response.statusCode == 201) {
        log(response.data.toString());
        final data = response.data['data'];
        final fetched = (data as List)
            .map((e) => TourismModel.fromJson(e))
            .toList();
        _tourism = fetched;
        log("successfully fetched");
      }
    } catch (e) {
      log(e.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getVehicles() async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await HomeServices().getVehicles();
      if (response.statusCode == 200 || response.statusCode == 201) {
        log(response.data.toString());
        final data = response.data['data'];
        final fetched = (data as List)
            .map((e) => VehicleModel.fromJson(e))
            .toList();
        _vehicles = fetched;
        log("successfully fetched");
      }
    } catch (e) {
      log(e.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
