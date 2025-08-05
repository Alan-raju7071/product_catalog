import 'package:flutter/material.dart';
import 'package:product_catalog/controller/product_controller.dart';
import 'package:product_catalog/model/product_model.dart';
import 'package:product_catalog/widgets/product_card.dart';




class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final _controller = ProductController();
  List<Product> _favorites = [];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  void _loadFavorites() async {
    final allProducts = await _controller.getProducts();
    final favIds = await _controller.getFavoriteIds();

    setState(() {
      _favorites = allProducts.where((p) => favIds.contains(p.id)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: GridView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: _favorites.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, childAspectRatio: 0.65),
        itemBuilder: (context, index) {
          return ProductCard(product: _favorites[index]);
        },
      ),
    );
  }
}
