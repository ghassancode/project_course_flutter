import 'package:flutter/material.dart';
import 'package:home_decore_app/model/furniture_model.dart';

class FavoriteProvider extends ChangeNotifier {
  final List<FurnitureModel> _favoriteItems = [];

  List<FurnitureModel> get favoriteItems => _favoriteItems;

  void toggleFavorite(FurnitureModel furniture) {
    final index = _favoriteItems.indexWhere((item) => item.id == furniture.id);
    if (index != -1) {
      _favoriteItems.removeAt(index);
    } else {
      _favoriteItems.add(furniture);
    }
    notifyListeners();
  }

  bool isFavorite(int id) {
    return _favoriteItems.any((item) => item.id == id);
  }

  void clearFavorites() {
    _favoriteItems.clear();
    notifyListeners();
  }
}
