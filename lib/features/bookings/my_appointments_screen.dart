import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/db_helper.dart';

class MyAppointmentsScreen extends StatelessWidget {
  const MyAppointmentsScreen({super.key});

  // دالة بسيطة لجلب المواعيد المحجوزة من قاعدة البيانات
  Future<List<Map<String, dynamic>>> getMyBookings() async {
    var dbClient = await DbHelper().db;
    return await dbClient.query('appointments');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('my_bookings'.tr)), // استخدام الترجمة
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: getMyBookings(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final booking = snapshot.data![index];
              return ListTile(
                leading: const Icon(Icons.event_available, color: Colors.green),
                title: Text("طبيب: ${booking['docName']}"),
                subtitle: Text("التاريخ: ${booking['date']}"),
                trailing: const Icon(Icons.check_circle_outline),
              );
            },
          );
        },
      ),
    );
  }
}