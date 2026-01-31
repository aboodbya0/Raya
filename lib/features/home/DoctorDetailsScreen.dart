import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth/auth_controller.dart';
// التعديل: استيراد الـ HomeController لاستخدامه في الحجز
import '../home/home_controller.dart';

class DoctorDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> doctor; // استقبال بيانات الدكتور

  const DoctorDetailsScreen({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    final authCtrl = Get.find<AuthController>();
    // التعديل: الوصول للمتحكم الخاص بالرئيسية
    final homeCtrl = Get.find<HomeController>();

    return Scaffold(
      appBar: AppBar(title: Text(doctor['name'])),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // معلومات الدكتور
            Center(
              child: Column(
                children: [
                  const CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
                  const SizedBox(height: 10),
                  Text(doctor['name'], style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  Text(doctor['specialty'], style: const TextStyle(color: Colors.grey)),
                ],
              ),
            ),
            const SizedBox(height: 30),

            const Text("المواعيد المتاحة اليوم:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            // عرض أوقات وهمية (كمثال للمناقشة)
            Wrap(
              spacing: 10,
              children: ["09:00 AM", "11:30 AM", "04:00 PM", "06:30 PM"].map((time) {
                return ChoiceChip(
                  label: Text(time),
                  selected: false,
                  onSelected: (val) {
                    Get.snackbar("تم الاختيار", "اخترت موعد الساعة $time");
                  },
                );
              }).toList(),
            ),

            const Spacer(),

            // زر تأكيد الحجز النهائي
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, foregroundColor: Colors.white),
                onPressed: () {
                  Get.defaultDialog(
                    title: "تأكيد الحجز",
                    middleText: "هل تريد تأكيد الحجز مع ${doctor['name']}؟",
                    textConfirm: "نعم",
                    textCancel: "إلغاء",
                    confirmTextColor: Colors.white,
                    onConfirm: () {
                      // --- التعديل: استدعاء دالة الحجز الفعلية ---
                      homeCtrl.bookAppointment(
                          doctor['name'],
                          authCtrl.userEmail.value
                      );
                      // ---------------------------------------
                      Get.back(); // إغلاق الديالوج
                      Get.back(); // العودة للرئيسية
                      // تم نقل الـ Snackbar لداخل دالة bookAppointment في الـ Controller
                    },
                  );
                },
                child: const Text("حجز موعد الآن", style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}