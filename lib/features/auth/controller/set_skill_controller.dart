import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:tapeit12/features/auth/data/model/all_skill_model.dart';
import 'package:tapeit12/features/auth/data/repo/skill_repo.dart';
import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../util/helper/sharepreference_class.dart';

class SkillController extends GetxController {
  final DioClient dioClient;
  final SkillRepo skillRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  SkillController({
    required this.dioClient,
    required this.skillRepo,
    required this.sharedPreferencesClass,
  });

  var searchQuery = ''.obs;
  var isSkillLoading = false.obs;
  var isAddLoading = false.obs;
  var isUpdateLoading = false.obs;
  var skillModel = Rxn<AllServicesModel>();

  /// Store originally selected skill IDs from API
  var originalSelectedIds = <int>[].obs;

  /// Store currently selected skill IDs (for UI changes)
  var selectedSkillIds = <int>[].obs;

  /// ================= get all skill API =================
  Future<void> getAllSkillInfo() async {
    isSkillLoading.value = true;

    try {
      ApiResponse apiResponse = await skillRepo.getAllSkill();
      debugPrint("===================== Get all skill Response: ${apiResponse.response}");

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {

        skillModel.value =
            AllServicesModel.fromJson(apiResponse.response!.data);

        /// ============ PRESELECT LOGIC ============

        originalSelectedIds.clear();
        selectedSkillIds.clear();

        final skills = skillModel.value?.data ?? [];

        for (var skill in skills) {
          /// Check ENUM value properly
          if (skill.userHasSkill == UserHasSkill.YES) {
            originalSelectedIds.add(skill.id ?? 0);
            selectedSkillIds.add(skill.id ?? 0);
          }
        }

        debugPrint("Preselected Skill IDs: $originalSelectedIds");
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load skill data');
      debugPrint("❌ Error: $e");
    } finally {
      isSkillLoading.value = false;
    }
  }

  /// ================= add skill api =================
  Future<bool> addSkills(List<int> serviceIds) async {
    try {
      final data = {
        "service_id": serviceIds,
      };

      isAddLoading.value = true;

      final apiResponse = await skillRepo.addSkill(data);

      isAddLoading.value = false;

      if (kDebugMode) {
        print("API Response: ${apiResponse.message}");
      }

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      if (apiResponse.response!.statusCode == 200) {
        originalSelectedIds.clear();
        originalSelectedIds.addAll(selectedSkillIds);

        await dioClient.updateHeader();
        return true;
      }

      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Add skill Error: $e\n$stackTrace");
      }
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    }
  }


  /// ================= update skill api =================
  Future<bool> updateSkills(List<int> serviceIds) async {
    try {
      final data = {
        "service_id": serviceIds,
        "_method" : "PUT"
      };

      isUpdateLoading.value = true;

      final apiResponse = await skillRepo.updateSkill(data);

      isUpdateLoading.value = false;

      if (kDebugMode) {
        print("API Response: ${apiResponse.message}");
      }

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      if (apiResponse.response!.statusCode == 200) {
        originalSelectedIds.clear();
        originalSelectedIds.addAll(selectedSkillIds);

        await dioClient.updateHeader();
        return true;
      }

      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Edit skill Error: $e\n$stackTrace");
      }
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    }
  }

  /// toggle selection logic
  void toggleSkillSelection(int id) {
    if (selectedSkillIds.contains(id)) {
      selectedSkillIds.remove(id);
    } else {
      selectedSkillIds.add(id);
    }
    debugPrint("Selected IDs after toggle: $selectedSkillIds");
  }

  /// Check if user has made changes
  bool get hasChanges {
    if (selectedSkillIds.length != originalSelectedIds.length) return true;

    final sortedCurrent = List<int>.from(selectedSkillIds)..sort();
    final sortedOriginal = List<int>.from(originalSelectedIds)..sort();

    return !listEquals(sortedCurrent, sortedOriginal);
  }

  /// Reset to original selection
  void resetToOriginal() {
    selectedSkillIds.clear();
    selectedSkillIds.addAll(originalSelectedIds);
  }
}
