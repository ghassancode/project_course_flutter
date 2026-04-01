import 'package:flutter/material.dart';
import 'package:home_decore_app/core/service_locator.dart';
import 'package:home_decore_app/model/furniture_model.dart';
import 'package:home_decore_app/services/furniture_service.dart';

class FurnitureProvider extends ChangeNotifier {
  List<FurnitureModel> _allFurniture = [];
  List<FurnitureModel> _bestSellingFurniture = [];
  bool _isLoading = false;

  List<FurnitureModel> get allFurniture => _allFurniture;
  List<FurnitureModel> get bestSellingFurniture => _bestSellingFurniture;
  bool get isLoading => _isLoading;

  final FurnitureService _furnitureService = getIt<FurnitureService>();

  Future<void> fetchAllFurniture() async {
    _isLoading = true;
    notifyListeners();

    _allFurniture = await _furnitureService.getAll();
    
    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchBestSellingFurniture() async {
    _isLoading = true;
    notifyListeners();

    _bestSellingFurniture = await _furnitureService.getBestSelling();

    _isLoading = false;
    notifyListeners();
  }
}
