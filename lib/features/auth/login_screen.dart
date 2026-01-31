import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'auth_controller.dart';
import 'package:raya/features/auth/signup_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // التعديل: إضافة متحكم لاسم المستخدم
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final authCtrl = Get.find<AuthController>();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView( // أضفت هذا لضمان عدم ظهور خطأ Overflow عند ظهور لوحة المفاتيح
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 80), // مساحة علوية
              Text('login'.tr, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),

              // التعديل: إضافة حقل اسم المستخدم
              TextField(
                  controller: nameController,
                  decoration: const InputDecoration(hintText: 'اسم المستخدم')
              ),
              const SizedBox(height: 10),

              TextField(controller: emailController, decoration: InputDecoration(hintText: 'email'.tr)),
              const SizedBox(height: 10),

              TextField(controller: passwordController, obscureText: true, decoration: const InputDecoration(hintText: 'Password')),
              const SizedBox(height: 20),

              Obx(() => authCtrl.isLoading.value
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                // التعديل: تمرير الاسم للدالة
                onPressed: () => authCtrl.login(
                    nameController.text,
                    emailController.text,
                    passwordController.text
                ),
                child: Text('login'.tr,),
              )),

              TextButton(
                onPressed: () => Get.to(() => const SignUpScreen()),
                child: const Text("ليس لديك حساب؟ سجل الآن", style: TextStyle(color: Colors.blueAccent),) ,
              )
            ],
          ),
        ),
      ),
    );
  }
}