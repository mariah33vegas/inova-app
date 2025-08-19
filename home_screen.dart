import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/woo_client.dart';
import '../models/category.dart';
import 'product_list_screen.dart';
import 'search_screen.dart';
import 'cart_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _client = WooClient();
  List<Category> _cats = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final cats = await _client.getCategories();
      setState(() { _cats = cats; _loading = false; });
    } catch(e) {
      setState(() { _loading = false; });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Eroare încărcare categorii: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final title = Text('Inova Interiors', style: GoogleFonts.manrope(fontWeight: FontWeight.w700));
    return Scaffold(
      appBar: AppBar(
        title: title,
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SearchScreen()));
          }),
          IconButton(icon: const Icon(Icons.shopping_bag_outlined), onPressed: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CartScreen()));
          }),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 1.1),
              itemCount: _cats.length,
              itemBuilder: (context, i) {
                final c = _cats[i];
                return InkWell(
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (_) =>
                        ProductListScreen(categoryId: c.id, categoryName: c.name)));
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: Theme.of(context).colorScheme.surface,
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        if (c.image != null)
                          Image.network(c.image!, fit: BoxFit.cover),
                        Container(color: Colors.black.withOpacity(0.25)),
                        Align(
                          alignment: Alignment.bottomLeft,
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Text(c.name, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
    );
  }
}
