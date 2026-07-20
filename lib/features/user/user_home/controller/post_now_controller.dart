

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class PostNowController extends GetxController {

  var selectedCategory = ''.obs;
  var selectedSubCategory = ''.obs;
  var selectedCategoryId = 0.obs;
  var selectedServiceId = 0.obs;

  final List<String> categories = [
    'Pet Service',
    'Movers',
    'Cleaning',
    'Beauty ',
    'Repair',
    'Home Services',
    'Car service'
  ];

  final List<String> subCategories = [
    'Haircut & styling (men )',
    'Haircut & styling ',
    'Haircut ',
    'Haircut & styling (men + women)'
  ];


  /// =============== for image ======================= ///
  final ImagePicker _picker = ImagePicker();
  var selectedImage = Rxn<XFile>();

  Future<void> pickImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      selectedImage.value = pickedFile;
    }
  }


   /// ======================== for main post screen ============= ///



}