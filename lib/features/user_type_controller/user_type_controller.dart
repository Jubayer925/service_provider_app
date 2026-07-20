import 'package:get/get.dart';
import '../../util/app_constants/app_constants.dart';
import '../../util/helper/sharepreference_class.dart';

class UserTypeController extends GetxController {
  final RxString userType = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserType();
  }

  Future<void> loadUserType() async {
    final type =
    await SharedPreferencesClass.getValue(AppConstants.profileType);
    userType.value = type ?? '';
  }

  Future<void> setUserType(String type) async {
    await SharedPreferencesClass.setValue(AppConstants.profileType, type);
    userType.value = type;
  }

  bool get isContractor => userType.value == 'contractor';
  bool get isCustomer => userType.value == 'customer';

  void clear() {
    userType.value = '';
  }
}
