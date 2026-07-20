import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/features/auth/controller/set_skill_controller.dart';
import '../../../../../util/app_colors/app_colors.dart';
import '../../../../../util/app_images/app_images.dart';
import '../../../../../util/text_style/app_text_style.dart';
import '../../../../contractor/contractor_bottom_nav/view/contractor_bottom_nav.dart';

class SetSkillScreen extends StatefulWidget {
  static const String routeName = '/set_skill_screen';
  SetSkillScreen({super.key});

  @override
  State<SetSkillScreen> createState() => _SetSkillScreenState();
}

class _SetSkillScreenState extends State<SetSkillScreen> {
  final SkillController skillController = Get.find<SkillController>();

  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    skillController.getAllSkillInfo();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),

              GestureDetector(
                onTap: () => Get.back(),
                child: SvgPicture.asset(
                  AppImages.authBackIcon,
                  height: 32.h,
                  width: 32.w,
                ),
              ),

              SizedBox(height: 24.h),

              Text(
                "Add Skills & Expertise",
                style: AppTextStyle.style(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textColor,
                ),
              ),

              SizedBox(height: 10.h),

              /// ================= SEARCH FIELD =================
              TextField(
                controller: searchController,
                onChanged: (value) {
                  skillController.searchQuery.value = value;
                },
                decoration: InputDecoration(
                  hintText: "Search skills...",
                  prefixIcon: Icon(Icons.search),
                  contentPadding: EdgeInsets.symmetric(vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: AppColors.primaryColor),
                  ),
                ),
              ),

              SizedBox(height: 10.h),

              /// ================= Skill List =================
              Obx(() {
                if (skillController.isSkillLoading.value) {
                  return Expanded(
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                final allData = skillController.skillModel.value?.data ?? [];

                /// ---------- SEARCH FILTER LOGIC ----------
                final filteredData = allData.where((skill) {
                  final query = skillController.searchQuery.value.toLowerCase();
                  final name = skill.name?.toLowerCase() ?? "";
                  return name.contains(query);
                }).toList();

                return Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: filteredData.length,
                    itemBuilder: (context, index) {
                      final value = filteredData[index];

                      return Obx(() {
                        bool isSelected = skillController.selectedSkillIds
                            .contains(value.id);

                        return GestureDetector(
                          onTap: () {
                            skillController
                                .toggleSkillSelection(value.id ?? 0);
                          },
                          child: Padding(
                            padding: EdgeInsets.only(bottom: 10),
                            child: Container(
                              height: 56.h,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  width: 1,
                                  color: isSelected
                                      ? AppColors.primaryColor
                                      : Color(0xffa3a3a3),
                                ),
                                color: isSelected
                                    ? AppColors.primaryColor.withOpacity(0.1)
                                    : Colors.transparent,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        value.name ?? "",
                                        style: AppTextStyle.style(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.textColor,
                                        ),
                                      ),
                                    ),

                                    Icon(
                                      isSelected
                                          ? Icons.check_circle
                                          : Icons.circle_outlined,
                                      color: isSelected
                                          ? AppColors.primaryColor
                                          : Colors.grey,
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      });
                    },
                  ),
                );
              }),

              /// ================= Save Button =================
              Obx(() {
                  return SizedBox(
                    height: 70.h,
                    width: double.infinity,
                    child: Center(
                      child: CustomElevatedButton(
                        onPressed: () async {
                          if(skillController.selectedSkillIds.isNotEmpty) {
                            if (kDebugMode) {
                              print("Selected Skill IDs: ${skillController.selectedSkillIds}");
                            }
                            final success = await skillController.addSkills(skillController.selectedSkillIds);

                            if(success) {
                              Get.offNamed(ContractorBottomNavScreen.routeName);
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Failed")));
                            }
                          }

                        },
                        child: skillController.isAddLoading.value
                            ? SizedBox(
                          height: 20.h,
                          width: 20.w,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        ) :
                        Text(
                          "Save",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.style(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.whiteColor
                          ),
                        ),
                      ),
                    ),
                  );
                }
              )
            ],
          ),
        ),
      ),
    );
  }
}
