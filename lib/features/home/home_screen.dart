import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth/auth_controller.dart';
import 'home_controller.dart';
import 'DoctorDetailsScreen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authCtrl = Get.find<AuthController>();
    final homeCtrl = Get.find<HomeController>();

    // قائمة الواجهات (الأطباء والمواعيد) - كما هي في كودك
    final List<Widget> pages = [
      // الواجهة الأولى: قائمة الأطباء
      Obx(() {
        if (homeCtrl.isLoading.value) return const Center(child: CircularProgressIndicator());
        return ListView.builder(
          itemCount: homeCtrl.doctors.length,
          itemBuilder: (context, index) {
            final doctor = homeCtrl.doctors[index];
            return Card(
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: Text(doctor['name']),
                subtitle: Text(doctor['specialty']),
                trailing: ElevatedButton(
                  onPressed: () => Get.to(() => DoctorDetailsScreen(doctor: doctor)),
                  child: Text('book_btn'.tr),
                ),
              ),
            );
          },
        );
      }),

      // الواجهة الثانية: قائمة مواعيد المستخدم
      Obx(() {
        if (homeCtrl.appointments.isEmpty) {
          return const Center(child: Text("لا توجد مواعيد محجوزة حالياً"));
        }
        return ListView.builder(
          itemCount: homeCtrl.appointments.length,
          itemBuilder: (context, index) {
            final appt = homeCtrl.appointments[index];
            return Card(
              color: Colors.blue.shade50,
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: const Icon(Icons.event_available, color: Colors.blue),
                title: Text("دكتور: ${appt['doctorName']}"),
                subtitle: Text("المريض: ${appt['userName']}\nالتاريخ: ${appt['date']} | الوقت: ${appt['time']}"),
                isThreeLine: true,
              ),
            );
          },
        );
      }),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Obx(() => Text(homeCtrl.selectedIndex.value == 0 ? "الأطباء" : "مواعيدي")),
        centerTitle: true,
      ),

      // --- التعديل: إرجاع كود الـ Drawer ليعرض البيانات الحقيقية والإعدادات ---
      drawer: Drawer(
        child: Column(
          children: [
            Obx(() => UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: Colors.blueAccent),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 40, color: Colors.blueAccent),
              ),
              accountName: Text(authCtrl.userName.value,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              accountEmail: Text(authCtrl.userEmail.value),
            )),
            ListTile(
              leading: const Icon(Icons.brightness_4),
              title: const Text("الوضع الليلي"),
              trailing: Obx(() => Switch(
                value: authCtrl.isDarkMode.value,
                onChanged: (val) => authCtrl.toggleTheme(),
              )),
            ),
            const Divider(),
            ExpansionTile(
              leading: const Icon(Icons.language),
              title: const Text("تغيير اللغة"),
              children: [
                ListTile(
                  title: const Text("العربية"),
                  onTap: () {
                    authCtrl.changeLanguage('ar');
                    Get.back();
                  },
                ),
                ListTile(
                  title: const Text("English"),
                  onTap: () {
                    authCtrl.changeLanguage('en');
                    Get.back();
                  },
                ),
              ],
            ),
            const Spacer(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("تسجيل الخروج", style: TextStyle(color: Colors.red)),
              onTap: () => Get.offAllNamed('/login'),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),

      // العرض بناءً على الزر المختار - كما هو في كودك
      body: Obx(() => pages[homeCtrl.selectedIndex.value]),

      // القائمة السفلية - كما هي في كودك
      bottomNavigationBar: Obx(() => BottomNavigationBar(
        currentIndex: homeCtrl.selectedIndex.value,
        onTap: (index) => homeCtrl.selectedIndex.value = index,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person_search), label: "الأطباء",backgroundColor: Colors.blueAccent),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: "المواعيد",backgroundColor: Colors.blueAccent),
        ],
      )),
    );
  }
}