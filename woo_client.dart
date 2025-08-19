import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config.dart';
import '../models/product.dart';
import '../models/category.dart';

class WooClient {
  final _base = AppConfig.baseUrl;

  Uri _u(String path, [Map<String, dynamic>? q]) {
    final qp = {
      'consumer_key': AppConfig.consumerKey,
      'consumer_secret': AppConfig.consumerSecret,
      ...?q,
    };
    return Uri.parse('$_base/wp-json/wc/v3$path').replace(queryParameters: qp);
  }

  Future<List<Category>> getCategories() async {
    final r = await http.get(_u('/products/categories', {'per_page': '50', 'hide_empty': 'true'}));
    if (r.statusCode != 200) throw Exception('Categories failed: ${r.statusCode}');
    final List data = json.decode(r.body);
    return data.map((e) => Category.fromJson(e)).toList();
  }

  Future<List<Product>> getProducts({int? category, int page = 1, String? search}) async {
    final q = {
      'per_page': '24',
      'page': '$page',
      if (category != null) 'category': '$category',
      if (search != null && search.isNotEmpty) 'search': search,
      'status': 'publish',
    };
    final r = await http.get(_u('/products', q));
    if (r.statusCode != 200) throw Exception('Products failed: ${r.statusCode}');
    final List data = json.decode(r.body);
    return data.map((e) => Product.fromJson(e)).toList();
  }

  Future<Product> getProduct(int id) async {
    final r = await http.get(_u('/products/$id'));
    if (r.statusCode != 200) throw Exception('Product failed: ${r.statusCode}');
    return Product.fromJson(json.decode(r.body));
  }
}
