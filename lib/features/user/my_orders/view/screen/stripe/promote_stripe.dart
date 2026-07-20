import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:tapeit12/features/user/my_orders/controller/my_order_controller.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../../bottom_nav/view/user_bottom_nav_screen.dart';

class AddStripeUrlLaunch extends StatefulWidget {
  final String link;

  const AddStripeUrlLaunch({super.key, required this.link});

  @override
  State<AddStripeUrlLaunch> createState() => _AddStripeUrlLaunchState();
}

class _AddStripeUrlLaunchState extends State<AddStripeUrlLaunch> {
  WebViewController? _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeWebView();
  }

  void _initializeWebView() {
    final url = widget.link.trim();
    log('Initializing WebView with URL: $url');
    
    final uri = Uri.tryParse(url);
    if (uri == null || !uri.hasScheme) {
      log('Invalid URL: $url');
      return;
    }

    final controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setUserAgent("Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/119.0.0.0 Mobile Safari/537.36")
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            log('WebView is loading (progress : $progress%)');
          },
          onPageStarted: (String url) {
            log('Page started loading: $url');
            if (mounted) setState(() => _isLoading = true);
          },
          onPageFinished: (String url) {
            log('Page finished loading: $url');
            if (mounted) setState(() => _isLoading = false);
          },
          onWebResourceError: (WebResourceError error) {
            log('''
              Page resource error:
                code: ${error.errorCode}
                description: ${error.description}
                errorType: ${error.errorType}
            ''');
          },
          onNavigationRequest: (NavigationRequest request) {
            log('Navigating to: ${request.url}');
            if (request.url.contains('redirect-app')) {
              Navigator.pop(context, true);
              final MyOrderController controller = Get.find<MyOrderController>();

              controller.getUserOrderList("in_progress");
              Future.delayed(const Duration(seconds: 2), () {
                Get.toNamed(UserBottomNavScreen.routeName);
              });
              return NavigationDecision.prevent;
            }
            if (request.url.contains('stripe/cancel')) {
              Navigator.pop(context, false);
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(uri);

    _controller = controller;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stripe Setup'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _controller == null
          ? const Center(child: Text("Invalid or missing URL"))
          : Stack(
              children: [
                WebViewWidget(controller: _controller!),
                if (_isLoading)
                  const Center(child: CircularProgressIndicator()),
              ],
            ),
    );
  }
}
