import 'package:get/get.dart';
import '../../core/db_helper.dart';

class HomeController extends GetxController {
  var doctors = [].obs; // قائمة الأطباء (مراقبة بـ GetX)
  var isLoading = true.obs;

  // --- التعديلات الجديدة ---
  var selectedIndex = 0.obs; // لتتبع الصفحة المختارة في القائمة السفلية
  var appointments = [].obs; // قائمة لتخزين المواعيد المحجوزة
  // -----------------------

  @override
  void onInit() {
    fetchDoctors();
    fetchAppointments(); // جلب المواعيد عند بدء التشغيل
    super.onInit();
  }

  // جلب الأطباء من SQFlite
  void fetchDoctors() async {
    try {
      isLoading.value = true;
      var dbClient = await DbHelper().db;
      List<Map<String, dynamic>> res = await dbClient.query('doctors');
      doctors.assignAll(res);
    } finally {
      isLoading.value = false;
    }
  }

  // جلب المواعيد من SQFlite (تعديل جديد)
  void fetchAppointments() async {
    try {
      var dbClient = await DbHelper().db;
      // جلب المواعيد (يمكنك إضافة شرط query حسب إيميل المستخدم لاحقاً)
      List<Map<String, dynamic>> res = await dbClient.query('appointments');
      appointments.assignAll(res);
    } catch (e) {
      print("Error fetching appointments: $e");
    }
  }

  // وظيفة الحجز (محدثة لتحديث القائمة فوراً)
  void bookAppointment(String docName, String userEmail) async {
    var dbClient = await DbHelper().db;
    await dbClient.insert('appointments', {
      'userEmail': userEmail,
      'docName': docName,
      'date': DateTime.now().toString().substring(0, 10)
    });

    fetchAppointments(); // تحديث القائمة فوراً بعد الحجز ليظهر في واجهة "مواعيدي"
    Get.snackbar("نجاح", "تم حجز الموعد مع $docName بنجاح");
  }
}