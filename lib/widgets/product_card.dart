import 'package:flutter/material.dart';
import 'package:product_catalog/controller/product_controller.dart';
import 'package:product_catalog/model/product_model.dart';
import 'package:product_catalog/view/product_detail_screen.dart';


class ProductCard extends StatefulWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  final _controller = ProductController();
  bool isFav = false;

  @override
  void initState() {
    super.initState();
    _initFav();
  }

  void _initFav() async {
    final fav = await _controller.isFavorite(widget.product.id);
    setState(() => isFav = fav);
  }

  void _toggleFavorite() async {
    await _controller.toggleFavorite(widget.product.id);
    setState(() => isFav = !isFav);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: () => Navigator.push(context,
            MaterialPageRoute(builder: (_) => ProductDetailScreen(product: widget.product))),
        child: Column(
          children: [
            Image.network(widget.product.image, height: 100, fit: BoxFit.contain),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(widget.product.title, maxLines: 2, overflow: TextOverflow.ellipsis),
            ),
            Text("₹${widget.product.price.toStringAsFixed(2)}"),
            IconButton(
              icon: Icon(isFav ? Icons.favorite : Icons.favorite_border, color: Colors.red),
              onPressed: _toggleFavorite,
            ),
          ],
        ),
      ),
    );
  }
}
