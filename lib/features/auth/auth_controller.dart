import 'package:flutter/material.dart'; // نحتاجها لتغيير الثيم واللغة
import 'package:get/get.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;
  var userEmail = ''.obs;

  // --- التعديلات الجديدة (الإضافات) ---
  var userName = 'زائر'.obs; // لحفظ اسم المستخدم
  var isDarkMode = false.obs; // لحفظ حالة الثيم
  // ----------------------------------

  // دالة تسجيل الدخول "الذكية" (تم تعديل البارامترات لاستقبال الاسم)
  void login(String name, String email, String password) async {
    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      Get.snackbar("تنبيه", "يرجى ملء الحقول");
      return;
    }

    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1));

    userName.value = name; // تخزين الاسم الجديد
    userEmail.value = email;
    isLoading.value = false;

    Get.offAllNamed('/home');
  }

  // دالة إنشاء الحساب للعرض (تم تعديلها لتأخذ الاسم أيضاً)
  void signUp(String name, String email, String password) async {
    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      Get.snackbar("تنبيه", "يرجى ملء كافة البيانات");
      return;
    }

    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1));

    userName.value = name; // تخزين الاسم
    userEmail.value = email;
    isLoading.value = false;

    Get.offAllNamed('/home');
  }

  // --- دوال التحكم في الإعدادات (إضافات جديدة) ---

  // دالة تبديل الثيم
  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
    Get.changeTheme(isDarkMode.value ? ThemeData.dark() : ThemeData.light());
  }

  // دالة تغيير اللغة
  void changeLanguage(String langCode) {
    var locale = Locale(langCode);
    Get.updateLocale(locale);
  }
}