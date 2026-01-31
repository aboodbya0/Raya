import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:raya/features/auth/login_screen.dart'; // تأكد من المسار الصحيح لصفحة اللوجن

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // الانتقال التلقائي بعد 3 ثوانٍ
    Future.delayed(const Duration(seconds: 3), () {
      Get.offAllNamed('/login'); // يستخدم الـ Routes التي عرفتها في الـ main
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.blueAccent, // لون الخلفية مطابق لهوية التطبيق
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // أيقونة التطبيق أو شعار (Logo)
            const Icon(
              Icons.medical_services,
              size: 100,
              color: Colors.white,
            ),
            const SizedBox(height: 20),
            // اسم التطبيق
            const Text(
              "رعاية الطبي",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            // مؤشر تحميل بسيط
            const CircularProgressIndicator(
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}