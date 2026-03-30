import 'package:flutter/material.dart';

import 'package:home_decore_app/core/widgets/empty-screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return EmptyScreen(
      title: "My Cart",
      icon: Icons.shopping_cart_outlined,
      text: "There are no items\n      in your cart",
    );
  }
}
