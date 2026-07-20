import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tapeit12/features/contractor/home/view/screen/contractor_home_screen.dart';
import 'package:tapeit12/features/user/my_orders/view/screen/my_orders_screen.dart';
import 'package:tapeit12/util/text_style/app_text_style.dart';
import '../../../../util/app_colors/app_colors.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../message/view/screen/message_list_screen.dart';
import '../../../user/profile/screen/profile_screen.dart';

class ContractorBottomNavController extends GetxController {
  int selectedIndex = 0;

  void setModeSelectedIndex(int index) {
    selectedIndex = 0;
    update();
  }

  void setSelectedIndex(int index) {
    selectedIndex = index;
    update();
  }

  void resetToHome() {
    selectedIndex = 0;
    update();
  }

  Widget buildBottomNavBar(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4B4B4B).withValues(alpha: 0.10),
            offset: const Offset(0, -3),
            blurRadius: 28,
            spreadRadius: 0,
          ),
        ],
      ),
      child: ClipRect(
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.whiteColor,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          selectedFontSize: 12.sp,
          unselectedFontSize: 12.sp,
          selectedItemColor: AppColors.primaryColor,
          selectedLabelStyle: AppTextStyle.style(
            fontWeight: FontWeight.w600,
            color: AppColors.primaryColor,
            fontSize: 12.sp,
          ),
          unselectedLabelStyle: AppTextStyle.style(
            fontWeight: FontWeight.w500,
            color: Color(0xff6C6E77),
            fontSize: 12.sp,
          ),
          currentIndex: selectedIndex,
          onTap: (index) => setSelectedIndex(index),
          items: [
            _buildNavItem(
              icon: AppImages.home,
              activeIcon: AppImages.homeFill,
              label: 'Home',
              isSelected: selectedIndex == 0,
            ),
            _buildNavItem(
              icon: AppImages.order,
              activeIcon: AppImages.orderFill,
              label: 'My Orders',
              isSelected: selectedIndex == 1,
            ),
            _buildNavItem(
              icon: AppImages.msg,
              activeIcon: AppImages.msgFill,
              label: 'Message',
              isSelected: selectedIndex == 2,
            ),
            _buildNavItem(
              icon: AppImages.profile,
              activeIcon: AppImages.profileFill,
              label: 'Profile',
              isSelected: selectedIndex == 3,
            ),
          ],
        ),
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem({
    required String icon,
    required String activeIcon,
    required String label,
    required bool isSelected,
  }) {
    return BottomNavigationBarItem(
      icon: Padding(
        padding: const EdgeInsets.only(top: 6),
        child: SvgPicture.asset(
          icon,
          height: 22.h,
          width: 22.w,
        ),
      ),
      activeIcon: Padding(
        padding: const EdgeInsets.only(top: 6),
        child: SvgPicture.asset(
          activeIcon,
          height: 22.h,
          width: 22.w,
        ),
      ),
      label: label,
    );
  }

  Widget getCurrentScreen() {
    switch (selectedIndex) {
      case 0:
        return ContractorHomeScreen();
      case 1:
        return MyOrderScreen();
      case 2:
        return MessageListScreen();
      case 3:
        return UserProfileScreen();
      default:
        return Container();
    }
  }
}