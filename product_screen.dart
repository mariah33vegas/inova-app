import 'package:flutter/material.dart';
import '../services/woo_client.dart';
import '../models/product.dart';
import 'cart_screen.dart';
import '../widgets/inherited_cart.dart';

class ProductScreen extends StatefulWidget {
  final int productId;
  const ProductScreen({super.key, required this.productId});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  final _client = WooClient();
  Product? _p;
  int _qty = 1;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await _client.getProduct(widget.productId);
    setState(() { _p = p; });
  }

  @override
  Widget build(BuildContext context) {
    final p = _p;
    if (p == null) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    final img = p.images.isNotEmpty ? p.images.first : null;

    return Scaffold(
      appBar: AppBar(title: Text(p.name, maxLines: 1, overflow: TextOverflow.ellipsis)),
      body: ListView(
        children: [
          if (img != null) AspectRatio(aspectRatio: 1.2, child: Image.network(img, fit: BoxFit.cover)),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(p.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text('${p.price} lei', style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    IconButton(onPressed: _qty>1?(){setState(()=>_qty--);} : null, icon: const Icon(Icons.remove_circle_outline)),
                    Text('$_qty'),
                    IconButton(onPressed: (){setState(()=>_qty++);}, icon: const Icon(Icons.add_circle_outline)),
                    const Spacer(),
                    FilledButton.icon(
                      onPressed: () {
                        Cart.of(context).add(p, _qty);
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Adăugat în coș')));
                      },
                      icon: const Icon(Icons.add_shopping_cart),
                      label: const Text('Adaugă'),
                    )
                  ],
                ),
                const SizedBox(height: 12),
                Text(p.shortDescription?.replaceAll(RegExp(r'<[^>]*>'), '') ?? ''),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: FilledButton(
            onPressed: () {
              Cart.of(context).add(p, _qty);
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CartScreen()));
            },
            child: const Text('Vezi coșul'),
          ),
        ),
      ),
    );
  }
}
