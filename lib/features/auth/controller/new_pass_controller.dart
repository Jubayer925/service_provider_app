

import 'package:get/get.dart';

class NewPassController extends GetxController {

  var isPasswordHidden = true.obs;
  var isConfirmHidden = true.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmHidden.value = !isConfirmHidden.value;
  }

}