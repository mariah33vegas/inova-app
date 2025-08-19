import 'package:flutter/material.dart';
import '../services/woo_client.dart';
import '../models/product.dart';
import 'product_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _client = WooClient();
  final _ctrl = TextEditingController();
  List<Product> _results = [];
  bool _loading = false;

  Future<void> _search() async {
    final q = _ctrl.text.trim();
    if (q.isEmpty) return;
    setState(() { _loading = true; });
    final items = await _client.getProducts(search: q);
    setState(() { _results = items; _loading = false; });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Căutare')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(child: TextField(controller: _ctrl, decoration: const InputDecoration(hintText: 'Caută produse…'), onSubmitted: (_) => _search())),
                const SizedBox(width: 8),
                FilledButton(onPressed: _search, child: const Icon(Icons.search)),
              ],
            ),
          ),
          if (_loading) const LinearProgressIndicator(),
          Expanded(
            child: ListView.builder(
              itemCount: _results.length,
              itemBuilder: (context, i) {
                final p = _results[i];
                final img = p.images.isNotEmpty ? p.images.first : null;
                return ListTile(
                  leading: img != null ? Image.network(img, width: 56, height: 56, fit: BoxFit.cover) : null,
                  title: Text(p.name, maxLines: 2, overflow: TextOverflow.ellipsis),
                  subtitle: Text('${p.price} lei'),
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => ProductScreen(productId: p.id))),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
