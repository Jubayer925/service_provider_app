import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tapeit12/features/auth/controller/new_pass_controller.dart';
import 'package:tapeit12/features/auth/controller/set_skill_controller.dart';
import 'package:tapeit12/features/auth/controller/verify_identity_controller.dart';
import 'package:tapeit12/features/auth/data/repo/skill_repo.dart';
import 'package:tapeit12/features/contractor/home/controller/auto_scroll_controller.dart';
import 'package:tapeit12/features/contractor/home/controller/browse_service_controller.dart';
import 'package:tapeit12/features/contractor/home/controller/contractor_home_controller.dart';
import 'package:tapeit12/features/contractor/home/controller/contractor_service_details_controller.dart';
import 'package:tapeit12/features/contractor/home/data/repo/contractor_home_repo.dart';
import 'package:tapeit12/features/contractor/home/data/repo/contractor_service_details_repo.dart';
import 'package:tapeit12/features/contractor/subscription_plan/data/repo/wallet_repo.dart';
import 'package:tapeit12/features/message/controller/chat_controller.dart';
import 'package:tapeit12/features/message/data/repo/chat_repo.dart';
import 'package:tapeit12/features/support/controller/support_controller.dart';
import 'package:tapeit12/features/support/data/repo/support_repo.dart';
import 'package:tapeit12/features/user/change_password/data/repo/password_repo.dart';
import 'package:tapeit12/features/user/my_orders/controller/my_order_controller.dart';
import 'package:tapeit12/features/user/my_orders/controller/others_profile_controller.dart';
import 'package:tapeit12/features/user/my_orders/data/repo/my_orders_repo.dart';
import 'package:tapeit12/features/user/notification/controller/notification_controller.dart';
import 'package:tapeit12/features/user/notification/data/notification_repo/notification_repo.dart';
import 'package:tapeit12/features/user/profile/data/repo/profile_repo.dart';
import 'package:tapeit12/features/user/user_home/controller/post_now_controller.dart';
import 'package:tapeit12/features/user/user_home/controller/user_home_controller.dart';
import 'package:tapeit12/features/user/user_home/data/repo/home_repo.dart';
import 'package:tapeit12/features/user_type_controller/user_type_controller.dart';
import 'package:tapeit12/util/app_constants/app_constants.dart';
import 'package:tapeit12/util/helper/sharepreference_class.dart';
import 'core/network/remote/dio/dio_client.dart';
import 'core/network/remote/dio/logging_interceptor.dart';
import 'features/auth/controller/email_verification_controller.dart';
import 'features/auth/controller/login_controller.dart';
import 'features/auth/controller/otp_verification_controller.dart';
import 'features/auth/controller/register_controller.dart';
import 'features/auth/data/repo/auth_repo.dart';
import 'features/contractor/contractor_bottom_nav/controller/contractor_nav_controller.dart';
import 'features/contractor/subscription_plan/controller/wallet_controller.dart';
import 'features/order_progress/controller/order_progress_controller.dart';
import 'features/splash/controller/splash_controller.dart';
import 'features/user/bottom_nav/controller/user_bottom_nav_controller.dart';
import 'features/user/change_password/controller/user_change_pass_controller.dart';
import 'features/user/profile/controller/edit_profile_controller.dart';


final sl = GetIt.instance;

Future<void> init() async {

  /// Core
  sl.registerLazySingleton(() => DioClient(AppConstants.baseUrl, sl(), loggingInterceptor: sl(), sharedPreferences: sl(),));

  /// Repository
  sl.registerLazySingleton(() => AuthRepo(dioClient: sl(), sharedPreferencesClass: sl()));
  sl.registerLazySingleton(() => ProfileRepo(dioClient: sl(), sharedPreferencesClass: sl()));
  sl.registerLazySingleton(() => PasswordRepo(dioClient: sl(), sharedPreferencesClass: sl()));
  sl.registerLazySingleton(() => UserHomeRepo(dioClient: sl(), sharedPreferencesClass: sl()));
  sl.registerLazySingleton(() => SupportRepo(dioClient: sl(), sharedPreferencesClass: sl()));
  sl.registerLazySingleton(() => UserOrderRepo(dioClient: sl(), sharedPreferencesClass: sl()));
  sl.registerLazySingleton(() => SkillRepo(dioClient: sl(), sharedPreferencesClass: sl()));
  sl.registerLazySingleton(() => ContractorHomeRepo(sharedPreferencesClass: sl(), dioClient: sl()));
  sl.registerLazySingleton(() => ContractorServiceDetailsRepo(sharedPreferencesClass: sl(), dioClient: sl()));
  sl.registerLazySingleton(() => NotificationRepo(sharedPreferencesClass: sl(), dioClient: sl()));
  sl.registerLazySingleton(() => ChatRepo(sharedPreferencesClass: sl(), dioClient: sl()));
  sl.registerLazySingleton(() => WalletRepo(sharedPreferencesClass: sl(), dioClient: sl()));

  /// Controller
  Get.lazyPut(() => SplashController(),fenix: true);
  Get.lazyPut(() => LoginController(authRepo: sl(), dioClient: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => OtpVerificationController(authRepo: sl(), dioClient: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => NewPassController(),fenix: true);
  Get.lazyPut(() => RegisterController(authRepo: sl(), dioClient: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => EmailVerificationController(authRepo: sl(), dioClient: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => SupportController(dioClient: sl(), supportRepo: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => OrderProgressController(),fenix: true);
  Get.lazyPut(() => NotificationController(dioClient: sl(), notificationRepo: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => ChatController(dioClient: sl(), chatRepo: sl(), sharedPreferencesClass: sl()),fenix: true);

  /// user
  Get.lazyPut(() => UserBottomNavController(),fenix: true);
  Get.lazyPut(() => EditProfileController(dioClient: sl(), profileRepo: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => UserChangePassController(dioClient: sl(), passwordRepo: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => MyOrderController(dioClient: sl(), orderRepo: sl(), sharedPreferencesClass: sl(), contractorHomeRepo: sl()),fenix: true);
  Get.lazyPut(() => UserHomeController(dioClient: sl(), userHomeRepo: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => PostNowController(),fenix: true);
  Get.lazyPut(() => UserTypeController(),fenix: true);
  Get.lazyPut(() => OthersProfileController(dioClient: sl(), orderRepo: sl(), sharedPreferencesClass: sl()),fenix: true);

  /// contractor
  Get.lazyPut(() => VerifyIdentityController(authRepo: sl(), dioClient: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => SkillController(skillRepo: sl(), dioClient: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => ContractorHomeController(contractorHomeRepo: sl(), dioClient: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => BrowseServiceController(contractorHomeRepo: sl(), dioClient: sl(), sharedPreferencesClass: sl()),fenix: true);
  Get.lazyPut(() => ContractorServiceDetailsController(contractorServiceDetailsRepo: sl(), dioClient: sl(), sharedPreferencesClass: sl(), orderRepo: sl()),fenix: true);
  Get.lazyPut(() => WalletController( dioClient: sl(), sharedPreferencesClass: sl(), walletRepo: sl()),fenix: true);
  Get.lazyPut(() => ContractorBottomNavController(),fenix: true);
  Get.lazyPut(() => PageViewController(),fenix: true);




  /// External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => SharedPreferencesClass());
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => LoggingInterceptor());


}