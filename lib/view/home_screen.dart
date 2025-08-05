import 'package:flutter/material.dart';
import 'package:product_catalog/controller/product_controller.dart';
import 'package:product_catalog/model/product_model.dart';
import 'package:product_catalog/widgets/product_card.dart';



import 'favorites_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _controller = ProductController();
  List<Product> _allProducts = [];
  List<Product> _filtered = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  void _loadProducts() async {
    final products = await _controller.getProducts();
    setState(() {
      _allProducts = products;
      _filtered = products;
      _isLoading = false;
    });
  }

  void _search(String query) {
    final filtered = _allProducts.where((p) => p.title.toLowerCase().contains(query.toLowerCase())).toList();
    setState(() => _filtered = filtered);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Catalog'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const FavoritesScreen()),
            ),
          )
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: _search,
              decoration: const InputDecoration(
                hintText: 'Search...',
                filled: true,
                border: OutlineInputBorder(),
              ),
            ),
          ),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : GridView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: _filtered.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, childAspectRatio: 0.65),
              itemBuilder: (context, index) {
                final product = _filtered[index];
                return ProductCard(product: product);
              },
            ),
    );
  }
}
