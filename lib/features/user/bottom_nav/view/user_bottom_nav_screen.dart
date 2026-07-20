


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tapeit12/features/user/bottom_nav/controller/user_bottom_nav_controller.dart';

import '../../../../util/app_colors/app_colors.dart';


class UserBottomNavScreen extends StatelessWidget {
  static const String routeName = '/landing';

  const UserBottomNavScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userBottomNavController = Get.put(UserBottomNavController());

    final args = Get.arguments;
    if(args !=null && args is int){
      userBottomNavController.setSelectedIndex(args);
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        AppExit.onExitApp(context);
      },
      child: GetBuilder<UserBottomNavController>(
        builder: (controller) {
          return Scaffold(
            body: controller.getCurrentScreen(),
            bottomNavigationBar: controller.buildBottomNavBar(context),
          );
        },
      ),
    );
  }
}





class AppExit {

  /// For Exit App
  static onExitApp(BuildContext context) {
    showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text("Exit App",),
                const SizedBox(height: 10),

                Text(
                  'Do you want to Exit?',
                ),
                const SizedBox(height: 20),

                /// Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    /// Cancel Button
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        foregroundColor: AppColors.primaryGreenColor,
                        backgroundColor: Colors.grey,
                        side: const BorderSide(color: AppColors.primaryGreenColor), // Border color
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 24,
                        ),
                      ),
                      onPressed: () {
                        Get.back();
                      },
                      child: Text(
                        'Cancel',
                      ),
                    ),

                    /// Exit Button
                    // ElevatedButton(
                    //   style: ElevatedButton.styleFrom(
                    //     foregroundColor: appWhiteColor,
                    //     backgroundColor: appOrangeColor,
                    //     shape: RoundedRectangleBorder(
                    //       borderRadius: BorderRadius.circular(30),
                    //     ),
                    //     padding: const EdgeInsets.symmetric(
                    //       vertical: 12,
                    //       horizontal: 24,
                    //     ),
                    //   ),
                    //   onPressed: () async{
                    //     SystemChannels.platform.invokeMethod('SystemNavigator.pop');
                    //   },
                    //   child: Text(
                    //     'Exit',
                    //     style: myStyleRobotoLarge(color: appWhiteColor),
                    //   ),
                    // ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

}