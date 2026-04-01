import 'package:home_decore_app/model/furniture_model.dart';

class CartItem {
  final FurnitureModel furniture;
  int quantity;

  CartItem({
    required this.furniture,
    this.quantity = 1,
  });
}
