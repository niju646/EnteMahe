import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:mahe/features/home/data/model/tourism_model.dart';
import 'package:mahe/features/toursims/data/models/tourism_detail_model.dart';
import 'package:mahe/features/toursims/data/services/tourism_service.dart';

class TourismProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<TourismModel> _tourismPlaces = [];
  List<TourismModel> get tourismPlaces => _tourismPlaces;

  ToursimDetailModel _tourismDetails = ToursimDetailModel();
  ToursimDetailModel get tourismDetails => _tourismDetails;

  bool _isFilterdByAreaLoading = false;
  bool get isFilterdByAreaLoading => _isFilterdByAreaLoading;
  int _currentPage = 1;
  int _totalPages = 1;
  final int _limit = 10;

  final bool _hasMore = true;
  bool get hasMore => _hasMore;

  int? _selectedAreaId;
  int? get selectedAreaId => _selectedAreaId;

  Future<void> getTouristPlace() async {
    _isLoading = true;
    _selectedAreaId = null;
    notifyListeners();
    try {
      final response = await TourismService().getTourismPlaces();
      if (response.statusCode == 200) {
        final data = response.data['data'];
        final fetched = (data as List)
            .map((e) => TourismModel.fromJson(e))
            .toList();
        _tourismPlaces = fetched;
        log("successfully fetched");
      }
    } catch (e) {
      log(e.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getTourismDetails({required int id}) async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await TourismService().getTourismDetails(id: id);
      if (response.statusCode == 200) {
        final data = response.data['data'];
        _tourismDetails = ToursimDetailModel.fromJson(data);
        log("successfully fetched");
      }
    } catch (e) {
      log(e.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getShopFilteredByArea({
    bool isLoadMore = false,
    required int areaId,
  }) async {
    if (_isFilterdByAreaLoading) return;

    _isFilterdByAreaLoading = true;
    notifyListeners();

    try {
      if (!isLoadMore) {
        _currentPage = 1;
        _tourismPlaces.clear();
        _selectedAreaId = areaId;
      }

      final response = await TourismService().getFilteredByArea(
        page: _currentPage,
        limit: _limit,
        areaId: areaId,
      );

      if (response.statusCode == 200) {
        _totalPages = response.data['totalPages'] ?? 1;
        final data = response.data['data'];
        final fetchedShops = (data as List)
            .map((e) => TourismModel.fromJson(e))
            .toList();
        _tourismPlaces.addAll(fetchedShops);
        if (_currentPage >= _totalPages) {
        } else {
          _currentPage++;
        }
      }
    } catch (e) {
      log(e.toString());
    } finally {
      _isFilterdByAreaLoading = false;
      notifyListeners();
    }
  }
}
