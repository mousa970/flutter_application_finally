import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;
  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return AppLocalizations(Localizations.localeOf(context));
  }

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      // Common
      'settings': 'Settings',
      'language': 'Language',
      'arabic': 'Arabic',
      'english': 'English',
      'dark_mode': 'Dark Mode',
      'notifications': 'Notifications',
      'account': 'Account',
      'change_password': 'Change Password',
      'help_support': 'Help & Support',
      'help_centre': 'Help Centre',
      'contact_us': 'Contact Us',
      'legal_info': 'Legal & Info',
      'about_app': 'About App',
      'privacy_policy': 'Privacy Policy',
      'terms_conditions': 'Terms & Conditions',
      'preferences': 'Preferences',
      'app_language': 'App Language',
      'night_mode': 'Night Mode',
      'lang_changed': 'Language changed to English',
      'choose_lang': 'Choose Language',
      'logout': 'Log Out',
      'save': 'Save',
      'edit': 'Edit',
      'version': 'Version',
      
      // Bottom Tabs
      'home': 'Home',
      'history': 'History',
      'saved': 'Saved',
      'profile': 'Profile',
      
      // Drawer
      'periodic_table': 'Periodic Table',
      'reactions': 'Reactions',
      'balancing_equation': 'Balancing Equation',
      'scientific_library': 'Scientific Library',
      
      // Home Tab
      'search_hint': 'Search equation history',
      'scan_equation': 'Scan Equation',
      'scan_desc': 'Scan a chemical equation to visualize in 3D',
      'scan_log': 'Scan Log',
      'total_records': 'Total records',
      'exothermic': 'EXOTHERMIC',
      'combustion': 'COMBUSTION',
      'synthesis': 'SYNTHESIS',
      
      // Profile
      'my_profile': 'My Profile',
      'personal_info': 'PERSONAL INFO',
      'full_name': 'Full Name',
      'phone_number': 'Phone Number',
      'email': 'Email',
      'dob': 'Date of Birth',
      'gender': 'Gender',
      'address': 'ADDRESS',
      'city': 'City',
      'enter_city': 'Enter your city',
      'no_name': 'No name yet',
      'member_since': 'Member since 2025',
      'not_set': 'Not set',
      'data_saved': 'Data saved successfully',
    },
    'ar': {
      // Common
      'settings': 'الإعدادات',
      'language': 'اللغة',
      'arabic': 'العربية',
      'english': 'الإنجليزية',
      'dark_mode': 'الوضع الليلي',
      'notifications': 'الإشعارات',
      'account': 'الحساب',
      'change_password': 'تغيير كلمة المرور',
      'help_support': 'المساعدة والدعم',
      'help_centre': 'مركز المساعدة',
      'contact_us': 'تواصل معنا',
      'legal_info': 'قانوني ومعلومات',
      'about_app': 'عن التطبيق',
      'privacy_policy': 'سياسة الخصوصية',
      'terms_conditions': 'الشروط والأحكام',
      'preferences': 'التفضيلات',
      'app_language': 'لغة التطبيق',
      'night_mode': 'الوضع الليلي',
      'lang_changed': 'تم تغيير اللغة إلى العربية',
      'choose_lang': 'اختر اللغة',
      'logout': 'تسجيل الخروج',
      'save': 'حفظ',
      'edit': 'تعديل',
      'version': 'الإصدار',

      // Bottom Tabs
      'home': 'الرئيسية',
      'history': 'السجل',
      'saved': 'المحفوظات',
      'profile': 'الملف الشخصي',

      // Drawer
      'periodic_table': 'الجدول الدوري',
      'reactions': 'التفاعلات',
      'balancing_equation': 'موازنة المعادلات',
      'scientific_library': 'المكتبة العلمية',

      // Home Tab
      'search_hint': 'البحث في سجل المعادلات',
      'scan_equation': 'مسح المعادلة',
      'scan_desc': 'امسح معادلة كيميائية لتصورها ثلاثي الأبعاد',
      'scan_log': 'سجل المسح',
      'total_records': 'إجمالي السجلات',
      'exothermic': 'طارد للحرارة',
      'combustion': 'احتراق',
      'synthesis': 'تخليق',

      // Profile
      'my_profile': 'ملفي الشخصي',
      'personal_info': 'معلومات شخصية',
      'full_name': 'الاسم الكامل',
      'phone_number': 'رقم الهاتف',
      'email': 'البريد الإلكتروني',
      'dob': 'تاريخ الميلاد',
      'gender': 'الجنس',
      'address': 'العنوان',
      'city': 'المدينة',
      'enter_city': 'أدخل مدينتك',
      'no_name': 'لا يوجد اسم بعد',
      'member_since': 'عضو منذ 2025',
      'not_set': 'لم يحدد',
      'data_saved': 'تم حفظ البيانات بنجاح',
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }
}
