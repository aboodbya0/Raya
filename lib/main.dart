import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'features/home/home_controller.dart';
// استيراد الملفات الخاصة بمشروعك (تأكد من صحة المسارات)
import 'package:raya/core/translations.dart';
import 'package:raya/features/auth/auth_controller.dart';
import 'package:raya/features/auth/login_screen.dart';
import 'package:raya/features/auth/signup_screen.dart';
import 'package:raya/features/home/home_screen.dart';
// التعديل: استيراد شاشة السكرين سبلاش (تأكد من المسار)
import 'package:raya/features/auth/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyCqk_kEZ1x-M--ZjDRY5IEsn88Cr79pvAQ",
        appId: "1:988798916560:android:7408f0d570fe288c248bd5",
        messagingSenderId: "988798916560",
        projectId: "raya-1855a",
        storageBucket: "raya-1855a.firebasestorage.app",
      ),
    );
    print("Firebase Initialized Successfully");
  } catch (e) {
    print("Firebase Initialization Error: $e");
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Raya Medical App',
      debugShowCheckedModeBanner: false,

      translations: MyTranslations(),
      locale: const Locale('ar'),
      fallbackLocale: const Locale('en'),

      initialBinding: BindingsBuilder(() {
        Get.put(AuthController(), permanent: true);
        Get.put(HomeController());
      }),

      // التعديل: جعل شاشة الـ Splash هي البداية
      initialRoute: '/splash',
      getPages: [
        // التعديل: إضافة مسار شاشة الـ Splash
        GetPage(name: '/splash', page: () => const SplashScreen()),
        GetPage(name: '/login', page: () => const LoginScreen()),
        GetPage(name: '/signup', page: () => const SignUpScreen()),
        GetPage(name: '/home', page: () => const HomeScreen()),
      ],

      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
        fontFamily: 'Cairo',
      ),
    );
  }
}