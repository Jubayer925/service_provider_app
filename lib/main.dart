import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tapeit12/util/app_routes/app_routes.dart';
import 'package:tapeit12/util/helper/di.dart';
import 'package:tapeit12/util/language/language.dart';
import 'di_container.dart' as di;
import 'features/splash/view/screens/splash_screen.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();


  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await GetStorage.init();
  diSetup();
  // NotificationService().initNotification();
  // FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  // await NotificationService().initNotification();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.white,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ),
  );

  final box = GetStorage();

  /// Saved language (default English)
  String savedLang = box.read('app_language') ?? 'en';

  await di.init();
  runApp(MyApp(savedLang));
}

class MyApp extends StatelessWidget {
  final String savedLanguage;

  const MyApp(this.savedLanguage, {super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,

          translations: LocalString(),

          locale: Locale(savedLanguage),

          fallbackLocale: const Locale('en'),

          title: 'ServiPro',

          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            useMaterial3: true,
          ),

          initialRoute: SplashScreen.routeName,
          getPages: AppRoutes.appRoutes,
        );
      },
    );
  }
}
