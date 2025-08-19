import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../config.dart';
import '../widgets/inherited_cart.dart';

class WebCheckoutScreen extends StatefulWidget {
  final List<CartItem> items;
  const WebCheckoutScreen({super.key, required this.items});

  @override
  State<WebCheckoutScreen> createState() => _WebCheckoutScreenState();
}

class _WebCheckoutScreenState extends State<WebCheckoutScreen> {
  late final WebViewController _ctrl;
  int _step = 0;
  bool _done = false;

  @override
  void initState() {
    super.initState();
    _ctrl = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(onPageFinished: _onPageFinished));
    // Start at cart page
    _ctrl.loadRequest(Uri.parse('${AppConfig.baseUrl}/cart/'));
  }

  Future<void> _onPageFinished(String url) async {
    if (_done) return;
    if (_step < widget.items.length) {
      // Add items sequentially using "add-to-cart" param
      final it = widget.items[_step];
      _step++;
      await _ctrl.loadRequest(Uri.parse('${AppConfig.baseUrl}/?add-to-cart=${it.product.id}&quantity=${it.qty}'));
    } else {
      _done = true;
      await _ctrl.loadRequest(Uri.parse('${AppConfig.baseUrl}/checkout/'));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Finalizare')),
      body: WebViewWidget(controller: _ctrl),
    );
  }
}
