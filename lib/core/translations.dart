import 'package:get/get.dart';

class MyTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    // النصوص باللغة الإنجليزية
    'en': {
      'title': 'Raya Medical',
      'login': 'Login',
      'signup': 'Sign Up',
      'email': 'Email Address',
      'password': 'Password',
      'home': 'Home',
      'welcome': 'Welcome',
      'book_now': 'Book Now',
      'error': 'Error',
      'success': 'Success',
    },

    // النصوص باللغة العربية
    'ar': {
      'title': 'رعاية الطبية',
      'login': 'تسجيل الدخول',
      'signup': 'إنشاء حساب',
      'email': 'البريد الإلكتروني',
      'password': 'كلمة المرور',
      'home': 'الرئيسية',
      'welcome': 'مرحباً بك',
      'book_now': 'احجز الآن',
      'error': 'خطأ',
      'success': 'تم بنجاح',
    },
  };
}