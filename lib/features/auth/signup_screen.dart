import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'auth_controller.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // التعديلات: إضافة المتحكمات وتجهيز AuthController
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final authController = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(title: Text('signup'.tr)), // استخدام الترجمة
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView( // لضمان عدم تداخل العناصر مع لوحة المفاتيح
          child: Column(
            children: [
              // التعديل: إضافة حقل اسم المستخدم
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'اسم المستخدم'),
              ),
              const SizedBox(height: 10),

              TextField(
                controller: emailController,
                decoration: InputDecoration(labelText: 'email'.tr),
              ),
              const SizedBox(height: 10),

              TextField(
                controller: passwordController,
                decoration: InputDecoration(labelText: 'password'.tr),
                obscureText: true,
              ),
              const SizedBox(height: 20),

              Obx(() => authController.isLoading.value
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                onPressed: () {
                  // التعديل: تمرير الاسم مع الإيميل والباسورد
                  authController.signUp(
                    nameController.text.trim(),
                    emailController.text.trim(),
                    passwordController.text.trim(),
                  );
                },
                child: Text('signup'.tr),
              )),
            ],
          ),
        ),
      ),
    );
  }
}