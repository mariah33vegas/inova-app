import 'package:flutter/material.dart';
import '../widgets/inherited_cart.dart';
import 'web_checkout_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Cart.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Coș')),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemCount: cart.items.length,
        itemBuilder: (context, i) {
          final item = cart.items[i];
          final img = item.product.images.isNotEmpty ? item.product.images.first : null;
          return ListTile(
            leading: img != null ? Image.network(img, width: 56, height: 56, fit: BoxFit.cover) : null,
            title: Text(item.product.name, maxLines: 2, overflow: TextOverflow.ellipsis),
            subtitle: Text('Cantitate: ${item.qty} • ${item.product.price} lei'),
            trailing: IconButton(icon: const Icon(Icons.delete_outline), onPressed: () => cart.remove(item.product.id)),
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: FilledButton(
            onPressed: cart.items.isEmpty ? null : () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => WebCheckoutScreen(items: cart.items)));
            },
            child: const Text('Finalizează comanda'),
          ),
        ),
      ),
    );
  }
}
