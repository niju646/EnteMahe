import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:mahe/features/classifieds/data/services/classified_service.dart';
import 'package:mahe/features/shops/data/model/category_model.dart';

class ClassifiedProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<CategoryModel> _categoryList = [];
  List<CategoryModel> get categoryList => _categoryList;

  Future<void> getClassifiedCategory() async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await ClassifiedService().getClassifiedCategory();
      if (response.statusCode == 200) {
        final data = response.data['classifiedCategories'];
        final categories = data[0]['category'] as List;

        _categoryList = categories
            .map((e) => CategoryModel.fromJson(e))
            .toList();
      }
    } catch (e) {
      log(e.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
