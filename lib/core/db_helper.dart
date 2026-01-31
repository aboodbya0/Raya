import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DbHelper {
  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await initDb();
    return _db!;
  }

  initDb() async {
    String path = join(await getDatabasesPath(), "medical_app.db");

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        // 1. إنشاء جدول الأطباء
        await db.execute(
            "CREATE TABLE doctors (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, specialty TEXT)"
        );

        // 2. إنشاء جدول المواعيد (كما هو مستخدم في HomeController)
        await db.execute(
            "CREATE TABLE appointments (id INTEGER PRIMARY KEY AUTOINCREMENT, userEmail TEXT, docName TEXT, date TEXT)"
        );

        // 3. إضافة بيانات أولية (أطباء) لتظهر فور تشغيل التطبيق
        await db.rawInsert(
            'INSERT INTO doctors(name, specialty) VALUES("د. أحمد محمد", "القلب والاوعية الدموية")'
        );
        await db.rawInsert(
            'INSERT INTO doctors(name, specialty) VALUES("د. سارة علي", "طب وجراحة الأسنان")'
        );
        await db.rawInsert(
            'INSERT INTO doctors(name, specialty) VALUES("Dr. James Smith", "Dermatology")'
        );
        await db.rawInsert(
            'INSERT INTO doctors(name, specialty) VALUES("د. ليلى حسن", "طب الأطفال")'
        );

        print("Database Tables Created and Initial Data Inserted");
      },
    );
  }
}