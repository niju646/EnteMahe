import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:mahe/features/home/data/model/store_model.dart';
import 'package:mahe/features/shops/data/model/category_model.dart';
import 'package:mahe/features/shops/data/model/shop_detail_model.dart';
import 'package:mahe/features/shops/data/services/shop_service.dart';

class ShopProvider extends ChangeNotifier {
  bool _isAreasLoading = false;
  bool _isShopsLoading = false;
  bool get isAreasLoading => _isAreasLoading;
  bool get isShopsLoading => _isShopsLoading;
  bool get isLoading => _isAreasLoading || _isShopsLoading;

  bool _isDetailLoading = false;
  bool get isDetailLoading => _isDetailLoading;

  List<CategoryModel> _categories = [];
  List<CategoryModel> get categories => _categories;

  bool _isCategoriesLoading = false;
  bool get isCategoriesLoading => _isCategoriesLoading;

  List<Map<String, dynamic>> _areas = [];
  List<Map<String, dynamic>> get areas => _areas;

  final List<StoreModel> _shops = [];
  List<StoreModel> get shops => _shops;

  ShopDetailModel? _shopDetail;
  ShopDetailModel? get shopDetail => _shopDetail;

  bool _isFilterdByAreaLoading = false;
  bool get isFilterdByAreaLoading => _isFilterdByAreaLoading;

  int? _selectedAreaId;
  int? get selectedAreaId => _selectedAreaId;

  int _currentPage = 1;
  int _totalPages = 1;
  final int _limit = 10;

  bool _hasMore = true;
  bool get hasMore => _hasMore;

  Future<void> getAreas() async {
    _isAreasLoading = true;
    notifyListeners();
    try {
      final response = await ShopService().getAreas();
      if (response.statusCode == 200) {
        _areas = List<Map<String, dynamic>>.from(response.data['areas']);

        log(_areas.toString());
        log("fetched sucessfully");
      }
    } catch (e) {
      log(e.toString());
    } finally {
      _isAreasLoading = false;
      notifyListeners();
    }
  }

  Future<void> getShops({bool isLoadMore = false}) async {
    if (_isShopsLoading) return;
    _selectedAreaId = null;
    _isShopsLoading = true;
    notifyListeners();

    try {
      if (!isLoadMore) {
        _currentPage = 1;
        _shops.clear();
        _selectedAreaId = null;
        _hasMore = true;
      }

      final response = await ShopService().getShops(
        page: _currentPage,
        limit: _limit,
      );

      if (response.statusCode == 200) {
        _totalPages = response.data['totalPages'] ?? 1;
        final data = response.data['data'];
        final newShops = (data as List)
            .map((e) => StoreModel.fromJson(e))
            .toList();
        _shops.addAll(newShops);
        if (_currentPage >= _totalPages) {
          _hasMore = false;
        } else {
          _currentPage++;
          _hasMore = true;
        }
      }
    } catch (e) {
      log(e.toString());
    } finally {
      _isShopsLoading = false;
      notifyListeners();
    }
  }

  void loadMore() {
    if (hasMore && !_isShopsLoading && !_isFilterdByAreaLoading) {
      if (_selectedAreaId != null) {
        getShopFilteredByArea(isLoadMore: true, areaId: _selectedAreaId!);
      } else {
        getShops(isLoadMore: true);
      }
    }
  }

  //get categories
  Future<void> getCategories() async {
    _isCategoriesLoading = true;
    notifyListeners();
    try {
      final response = await ShopService().getCategories();
      if (response.statusCode == 200) {
        final data = response.data['shopCategories'][0]['category'];
        _categories = (data as List)
            .map((e) => CategoryModel.fromJson(e))
            .toList();
      }
    } catch (e) {
      log(e.toString());
    } finally {
      _isCategoriesLoading = false;
      notifyListeners();
    }
  }

  //get stop details screen
  Future<void> getShopDetails({required int id}) async {
    _isDetailLoading = true;
    notifyListeners();
    try {
      final response = await ShopService().getShopDetails(id: id);
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data['shop'];
        _shopDetail = ShopDetailModel.fromJson(data);
        log("fetched successfully");
      }
    } catch (e) {
      log(e.toString());
    } finally {
      _isDetailLoading = false;
      notifyListeners();
    }
  }

  //get filtered by area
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
        _shops.clear();
        _selectedAreaId = areaId;
        _hasMore = true;
      }

      final response = await ShopService().getFilteredByArea(
        page: _currentPage,
        limit: _limit,
        areaId: areaId,
      );

      if (response.statusCode == 200) {
        _totalPages = response.data['totalPages'] ?? 1;
        final data = response.data['data'];
        final fetchedShops = (data as List)
            .map((e) => StoreModel.fromJson(e))
            .toList();
        _shops.addAll(fetchedShops);
        if (_currentPage >= _totalPages) {
          _hasMore = false;
        } else {
          _currentPage++;
          _hasMore = true;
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
