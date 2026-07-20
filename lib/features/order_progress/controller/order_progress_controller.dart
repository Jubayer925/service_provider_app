


import 'package:get/get.dart';

class OrderProgressController extends GetxController {

  var isExpanded = true.obs;
  var isCompleteExpanded = false.obs;


  void toggleExpanded() {
    isExpanded.value = !isExpanded.value;

}

  void toggleCompleteExpanded() {
    isCompleteExpanded.value = !isCompleteExpanded.value;

  }

}