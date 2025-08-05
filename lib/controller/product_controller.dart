import 'package:product_catalog/model/product_model.dart';
import 'package:product_catalog/service/api_service.dart';
import 'package:shared_preferences/shared_preferences.dart';


class ProductController {
  final ApiService _api = ApiService();

  Future<List<Product>> getProducts() async => await _api.fetchProducts();

  Future<List<int>> getFavoriteIds() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList("favorites")?.map(int.parse).toList() ?? [];
  }

  Future<void> toggleFavorite(int productId) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> favList = prefs.getStringList("favorites") ?? [];

    if (favList.contains(productId.toString())) {
      favList.remove(productId.toString());
    } else {
      favList.add(productId.toString());
    }

    await prefs.setStringList("favorites", favList);
  }

  Future<bool> isFavorite(int productId) async {
    final favIds = await getFavoriteIds();
    return favIds.contains(productId);
  }
}
