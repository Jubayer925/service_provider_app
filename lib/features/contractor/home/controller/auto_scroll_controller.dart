import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PageViewController extends GetxController {
  final RxInt currentPage = 0.obs;
  Timer? _timer;
  final int itemCount = 5;
  late PageController pageController;

  @override
  void onInit() {
    super.onInit();
    pageController = PageController(viewportFraction: 1.0);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      startAutoScroll();
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    pageController.dispose();
    super.onClose();
  }

  void startAutoScroll() {
    _timer?.cancel(); // safety

    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!pageController.hasClients) return; // 🔥 critical fix

      if (currentPage.value < itemCount - 1) {
        currentPage.value++;
      } else {
        currentPage.value = 0;
      }

      pageController.animateToPage(
        currentPage.value,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  void onPageChanged(int index) {
    currentPage.value = index;
  }
}
