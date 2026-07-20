import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:tapeit12/features/about_privacy_terms/view/screens/about_screen.dart';
import 'package:tapeit12/features/about_privacy_terms/view/screens/terms_screen.dart';
import 'package:tapeit12/features/auth/view/screens/login_forgot/forgot_otp_screen.dart';
import 'package:tapeit12/features/auth/view/screens/login_forgot/forgot_password_screen.dart';
import 'package:tapeit12/features/auth/view/screens/login_forgot/login_screen.dart';
import 'package:tapeit12/features/auth/view/screens/login_forgot/new_pass_screen.dart';
import 'package:tapeit12/features/auth/view/screens/register/email_verification_screen.dart';
import 'package:tapeit12/features/auth/view/screens/register/register_screen.dart';
import 'package:tapeit12/features/auth/view/screens/register/verification_under_review.dart';
import 'package:tapeit12/features/auth/view/screens/set_skill/view_skills_screen.dart';
import 'package:tapeit12/features/contractor/contractor_my_orders/view/screens/contractor_progress_service_details.dart';
import 'package:tapeit12/features/contractor/home/view/screen/browse_service_screen.dart';
import 'package:tapeit12/features/contractor/home/view/screen/contractor_hom_service_details.dart';
import 'package:tapeit12/features/contractor/home/view/screen/contractor_home_screen.dart';
import 'package:tapeit12/features/contractor/home/view/screen/start_bidding_screen.dart';
import 'package:tapeit12/features/contractor/subscription_plan/view/screen/wallet_screen.dart';
import 'package:tapeit12/features/message/view/screen/contractor_custom_offer_screen.dart';
import 'package:tapeit12/features/support/view/screen/new_support_screen.dart';
import 'package:tapeit12/features/support/view/screen/support_chat.dart';
import 'package:tapeit12/features/support/view/screen/support_screen.dart';
import 'package:tapeit12/features/user/my_orders/view/screen/complete_service_screen.dart';
import 'package:tapeit12/features/user/my_orders/view/screen/pending_service_details_screen.dart';
import 'package:tapeit12/features/user/my_orders/view/screen/progress_related_screens/bidder_profile_info.dart';
import 'package:tapeit12/features/user/change_password/view/screen/change_password_screen.dart';
import 'package:tapeit12/features/user/my_orders/view/screen/progress_related_screens/bidding_history_screen.dart';
import 'package:tapeit12/features/user/my_orders/view/screen/progress_related_screens/promote_request_screen.dart';
import 'package:tapeit12/features/user/notification/view/screen/user_notification_screen.dart';
import 'package:tapeit12/features/user/user_home/view/screen/custom_post_screen.dart';
import 'package:tapeit12/features/user/user_home/view/screen/post_now_screen.dart';
import 'package:tapeit12/features/user/user_home/view/screen/user_home_screen.dart';
import '../../features/auth/view/screens/register/select_role_screen.dart';
import '../../features/auth/view/screens/register/verify_your_identity_screen.dart';
import '../../features/auth/view/screens/set_skill/set_skill_screen.dart';
import '../../features/contractor/contractor_bottom_nav/view/contractor_bottom_nav.dart';
import '../../features/contractor/contractor_my_orders/view/screens/contractor_completed_details_screen.dart';
import '../../features/contractor/contractor_my_orders/view/screens/contractor_pending_details_screen.dart';
import '../../features/contractor/home/view/screen/customer_profile_info_screen.dart';
import '../../features/message/view/screen/inbox_screen.dart';
import '../../features/message/view/screen/message_list_screen.dart';
import '../../features/order_progress/view/screen/order_progress_screen.dart';
import '../../features/splash/view/screens/splash_screen.dart';
import '../../features/user/bottom_nav/view/user_bottom_nav_screen.dart';
import '../../features/user/my_orders/view/screen/my_orders_screen.dart';
import '../../features/user/my_orders/view/screen/progress_related_screens/pending_contractor_profile_info.dart';
import '../../features/user/profile/screen/edit_profile_screen.dart';
import '../../features/user/profile/screen/profile_screen.dart';
import '../../features/user/user_home/view/screen/cat_wise_services.dart';
import '../../features/user/user_home/view/screen/main_post_screen.dart';






class AppRoutes {
  static int duration = 300;

  static final appRoutes = [

    /// ========================= Auth and Splash ===================
    defaultTransitionPage(name: SplashScreen.routeName, page: () => SplashScreen()),
    defaultTransitionPage(name: LoginScreen.routeName, page: () => LoginScreen()),
    defaultTransitionPage(name: ForgotPassScreen.routeName, page: () => ForgotPassScreen()),
    defaultTransitionPage(name: OtpVerificationScreen.routeName, page: () => OtpVerificationScreen()),
    defaultTransitionPage(name: NewPasswordScreen.routeName, page: () => NewPasswordScreen()),
    defaultTransitionPage(name: SelectRoleScreen.routeName, page: () => SelectRoleScreen()),
    defaultTransitionPage(name: RegisterScreen.routeName, page: () => RegisterScreen()),
    defaultTransitionPage(name: EmailVerificationScreen.routeName, page: () => EmailVerificationScreen()),


    defaultTransitionPage(name: AboutScreen.routeName, page: () => AboutScreen()),
    defaultTransitionPage(name: TermsScreen.routeName, page: () => TermsScreen()),
    defaultTransitionPage(name: MessageListScreen.routeName, page: () => MessageListScreen()),
    defaultTransitionPage(name: InboxScreen.routeName, page: () => InboxScreen()),
    defaultTransitionPage(name: SupportScreen.routeName, page: () => SupportScreen()),
    defaultTransitionPage(name: NewSupportScreen.routeName, page: () => NewSupportScreen()),
    defaultTransitionPage(name: SupportChat.routeName, page: () => SupportChat()),
    defaultTransitionPage(name: OrderProgressScreen.routeName, page: () => OrderProgressScreen()),


    /// ======================== user ===========================
    defaultTransitionPage(name: UserBottomNavScreen.routeName, page: () => UserBottomNavScreen()),
    defaultTransitionPage(name: UserProfileScreen.routeName, page: () => UserProfileScreen()),
    defaultTransitionPage(name: EditProfileScreen.routeName, page: () => EditProfileScreen()),
    defaultTransitionPage(name: UserNotificationScreen.routeName, page: () => UserNotificationScreen()),
    defaultTransitionPage(name: UserChangePasswordScreen.routeName, page: () => UserChangePasswordScreen()),
    defaultTransitionPage(name: MyOrderScreen.routeName, page: () => MyOrderScreen()),
    defaultTransitionPage(name: BiddingHistoryScreen.routeName, page: () => BiddingHistoryScreen()),
    defaultTransitionPage(name: PromoteRequestScreen.routeName, page: () => PromoteRequestScreen()),
    defaultTransitionPage(name: BidderProfileInfo.routeName, page: () => BidderProfileInfo()),
    defaultTransitionPage(name: PendingServiceDetailsScreen.routeName, page: () => PendingServiceDetailsScreen()),
    defaultTransitionPage(name: CompletedServiceDetailsScreen.routeName, page: () => CompletedServiceDetailsScreen()),
    defaultTransitionPage(name: UserHomeScreen.routeName, page: () => UserHomeScreen()),
    defaultTransitionPage(name: PostNowScreen.routeName, page: () => PostNowScreen()),
    defaultTransitionPage(name: CustomPostScreen.routeName, page: () => CustomPostScreen()),
    defaultTransitionPage(name: MainPostScreen.routeName, page: () => MainPostScreen()),
    defaultTransitionPage(name: PendingContractorProfileInfo.routeName, page: () => PendingContractorProfileInfo()),
    defaultTransitionPage(name: UserCatWiseServices.routeName, page: () => UserCatWiseServices()),

    /// =========================== contractor ========================= ///
    defaultTransitionPage(name: VerifyYourIdentityScreen.routeName, page: () => VerifyYourIdentityScreen()),
    defaultTransitionPage(name: VerificationUnderReview.routeName, page: () => VerificationUnderReview()),
    defaultTransitionPage(name: ContractorBottomNavScreen.routeName, page: () => ContractorBottomNavScreen()),
    defaultTransitionPage(name: ContractorCustomOffer.routeName, page: () => ContractorCustomOffer()),
    defaultTransitionPage(name: ContractorProgressServiceDetails.routeName, page: () => ContractorProgressServiceDetails()),
    defaultTransitionPage(name: WalletScreen.routeName, page: () => WalletScreen()),
    defaultTransitionPage(name: ContractorHomeScreen.routeName, page: () => ContractorHomeScreen()),
    defaultTransitionPage(name: ContractorHomeServiceDetails.routeName, page: () => ContractorHomeServiceDetails()),
    defaultTransitionPage(name: StartBiddingScreen.routeName, page: () => StartBiddingScreen()),
    defaultTransitionPage(name: BrowseServiceScreen.routeName, page: () => BrowseServiceScreen()),
    defaultTransitionPage(name: ContractorPendingServiceDetailsScreen.routeName, page: () => ContractorPendingServiceDetailsScreen()),
    defaultTransitionPage(name: ContractorCompletedServiceDetailsScreen.routeName, page: () => ContractorCompletedServiceDetailsScreen()),
    defaultTransitionPage(name: CustomerProfileInfoScreen.routeName, page: () => CustomerProfileInfoScreen()),
    defaultTransitionPage(name: SetSkillScreen.routeName, page: () => SetSkillScreen()),
    defaultTransitionPage(name: ViewSkillScreen.routeName, page: () => ViewSkillScreen()),

  ];
}




//
GetPage defaultTransitionPage({
  required String name,
  required GetPageBuilder page,
}) {
  return GetPage(
    name: name,
    page: page,
    transition: Transition.noTransition,
    transitionDuration: Duration(milliseconds: AppRoutes.duration),
  );
}

// for argument pass route
GetPage dynamicArgumentPage({
  required String name,
  required Widget Function(dynamic args) pageBuilder,
}) {
  return GetPage(
    name: name,
    page: () => pageBuilder(Get.arguments),
    transition: Transition.noTransition,
    transitionDuration: Duration(milliseconds: AppRoutes.duration),
  );
}
