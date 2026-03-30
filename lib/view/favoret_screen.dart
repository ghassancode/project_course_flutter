import 'package:flutter/material.dart';
import 'package:home_decore_app/core/widgets/empty-screen.dart';

class FavoretScreen extends StatelessWidget {
  const FavoretScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return EmptyScreen(
      icon: Icons.favorite_border,
      text: "Your Wishlist is\n       Empty.",
      title: "Wishlist",
    );
  }
}
