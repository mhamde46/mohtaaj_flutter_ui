
import 'package:flutter/widgets.dart';

class AppLocalizations {
  final Locale locale;
  AppLocalizations(this.locale);

  static const supportedLocales = [Locale('ar'), Locale('en')];

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  static final Map<String, Map<String, String>> _v = {
    'en': {
      'welcome_title': 'Mohtaaj',
      'welcome_sub': "Give what you don't need — find what others need nearby",
      'login': 'Login',
      'register': 'Register',
      'email': 'Email',
      'password': 'Password',
      'continue': 'Continue',
      'home': 'Home',
      'requests': 'Requests',
      'chats': 'Chats',
      'profile': 'Profile',
      'add_item': 'Add item',
      'edit_item': 'Edit item',
      'description': 'Description',
      'category': 'Category',
      'post': 'Post',
      'message': 'Message',
      'send': 'Send',
      'logout': 'Logout',
      'price': 'Price',
      'buy': 'Buy',
      'seller': 'Seller',
      'verified': 'Verified',
      'not_verified': 'Not verified',
      'deals': 'Successful deals',
      'rating': 'Rating',
      'view_profile': 'View profile',
      'change_photo': 'Change photo',
      'points': 'Points',
      'badges': 'Badges',
      'trust_safety': 'Trust & Safety',
      'verify_now': 'Verify now',
      'saved_searches': 'Saved searches',
      'save_search': 'Save this search',
      'pay_with': 'Pay with',
      'layra_pay': 'Layra Pay',
      'card': 'Card',
      'cash': 'Cash on pickup',
      'edit_profile': 'Edit profile',
    },
    'ar': {
      'welcome_title': 'محتاج',
      'welcome_sub': 'شارك ما لا تحتاجه واعثر على ما يحتاجه الآخرون بالقرب منك',
      'login': 'تسجيل الدخول',
      'register': 'إنشاء حساب',
      'email': 'البريد الإلكتروني',
      'password': 'كلمة المرور',
      'continue': 'متابعة',
      'home': 'الرئيسية',
      'requests': 'الطلبات',
      'chats': 'المحادثات',
      'profile': 'حسابي',
      'add_item': 'إضافة عنصر',
      'edit_item': 'تعديل عنصر',
      'description': 'الوصف',
      'category': 'التصنيف',
      'post': 'نشر',
      'message': 'رسالة',
      'send': 'إرسال',
      'logout': 'تسجيل الخروج',
      'price': 'السعر',
      'buy': 'شراء',
      'seller': 'الحساب',
      'verified': 'موثق',
      'not_verified': 'غير موثق',
      'deals': 'الصفقات الناجحة',
      'rating': 'التقييم',
      'view_profile': 'عرض الملف',
      'change_photo': 'تغيير الصورة',
      'points': 'النقاط',
      'badges': 'الشارات',
      'trust_safety': 'الثقة والأمان',
      'verify_now': 'توثيق الآن',
      'saved_searches': 'عمليات البحث المحفوظة',
      'save_search': 'حفظ هذا البحث',
      'pay_with': 'الدفع بواسطة',
      'layra_pay': 'محفظة ليرة',
      'card': 'بطاقة',
      'cash': 'نقدًا عند الاستلام',
      'edit_profile': 'تعديل الملف',
    }
  };

  String t(String key) => _v[locale.languageCode]?[key] ?? _v['en']![key] ?? key;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();
  @override
  bool isSupported(Locale locale) => AppLocalizations.supportedLocales.any((l) => l.languageCode == locale.languageCode);
  @override
  Future<AppLocalizations> load(Locale locale) async => AppLocalizations(locale);
  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) => false;
}
