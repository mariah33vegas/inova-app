import 'package:flutter/material.dart';
import '../services/woo_client.dart';
import '../models/product.dart';
import 'product_screen.dart';

class ProductListScreen extends StatefulWidget {
  final int categoryId;
  final String categoryName;
  const ProductListScreen({super.key, required this.categoryId, required this.categoryName});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final _client = WooClient();
  final _items = <Product>[];
  int _page = 1;
  bool _loading = true;
  bool _hasMore = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (!_hasMore) return;
    setState(() { _loading = true; });
    final products = await _client.getProducts(category: widget.categoryId, page: _page);
    setState(() {
      _items.addAll(products);
      _loading = false;
      _hasMore = products.isNotEmpty;
      if (_hasMore) _page++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.categoryName)),
      body: NotificationListener<ScrollNotification>(
        onNotification: (sn) {
          if (sn.metrics.pixels >= sn.metrics.maxScrollExtent - 200 && !_loading) {
            _load();
          }
          return false;
        },
        child: GridView.builder(
          padding: const EdgeInsets.all(12),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: .65, crossAxisSpacing: 10, mainAxisSpacing: 10),
          itemCount: _items.length,
          itemBuilder: (context, i) {
            final p = _items[i];
            final img = p.images.isNotEmpty ? p.images.first : null;
            return InkWell(
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => ProductScreen(productId: p.id))),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Theme.of(context).colorScheme.surface,
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8)],
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: img != null ? Image.network(img, fit: BoxFit.cover, width: double.infinity) : const SizedBox.shrink()),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(p.name, maxLines: 2, overflow: TextOverflow.ellipsis),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(8,0,8,8),
                      child: Text('${p.price} lei', style: const TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
