import 'dart:convert';
import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  Map<String, String>? _localizedStrings;

  Future<bool> load() async {
    final langCode = locale.languageCode;
    final jsonString = _translations[langCode] ?? _translations['en']!;
    _localizedStrings = jsonString;
    return true;
  }

  String translate(String key, {List<String>? params}) {
    final value = _localizedStrings?[key] ?? key;
    if (params != null && params.isNotEmpty) {
      return _interpolate(value, params);
    }
    return value;
  }

  String _interpolate(String value, List<String> params) {
    String result = value;
    for (int i = 0; i < params.length; i++) {
      result = result.replaceAll('{$i}', params[i]);
    }
    return result;
  }

  /// Convenience getters
  String get appName => translate('appName');
  String get settings => translate('settings');
  String get preferences => translate('preferences');
  String get darkMode => translate('darkMode');
  String get language => translate('language');
  String get account => translate('account');
  String get notifications => translate('notifications');
  String get privacy => translate('privacy');
  String get signOut => translate('signOut');
  String get cancel => translate('cancel');
  String get save => translate('save');
  String get submit => translate('submit');
  String get loading => translate('loading');
  String get error => translate('error');
  String get retry => translate('retry');
  String get welcome => translate('welcome');
  String get email => translate('email');
  String get password => translate('password');
  String get login => translate('login');
  String get signUp => translate('signUp');
  String get forgotPassword => translate('forgotPassword');
  String get orContinueWith => translate('orContinueWith');
  String get googleSignIn => translate('googleSignIn');
  String get appleSignIn => translate('appleSignIn');
  String get joinClass => translate('joinClass');
  String get createClass => translate('createClass');
  String get className => translate('className');
  String get classCode => translate('classCode');
  String get assignments => translate('assignments');
  String get lessons => translate('lessons');
  String get chat => translate('chat');
  String get schedule => translate('schedule');
  String get leaderboard => translate('leaderboard');
  String get noEvents => translate('noEvents');
  String get search => translate('search');
  String get aiAssistant => translate('aiAssistant');
  String get typeMessage => translate('typeMessage');
  String get dashboard => translate('dashboard');
  String get myClasses => translate('myClasses');
  String get profile => translate('profile');
  String get helpFAQ => translate('helpFAQ');
  String get chooseAvatar => translate('chooseAvatar');
  String get semesterAndCurriculum => translate('semesterAndCurriculum');
  String get aboutThisCourse => translate('aboutThisCourse');
  String get courseDescription => translate('courseDescription');
  String get homeworkText => translate('homeworkText');
  String get files => translate('files');
  String get attachments => translate('attachments');
  String get done => translate('done');
  String get publicationDate => translate('publicationDate');
  String get teacher => translate('teacher');
  String get delete => translate('delete');
  String get edit => translate('edit');
  String get createEvent => translate('createEvent');
  String get eventTitle => translate('eventTitle');
  String get eventDescription => translate('eventDescription');
  String get selectDate => translate('selectDate');
  String get selectTime => translate('selectTime');
  String get english => translate('english');
  String get arabic => translate('arabic');
  String get system => translate('system');

  static const Map<String, Map<String, String>> _translations = {
    'en': {
      'appName': 'Insyte',
      'settings': 'Settings',
      'preferences': 'PREFERENCES',
      'darkMode': 'Dark Mode',
      'language': 'Language',
      'account': 'ACCOUNT',
      'notifications': 'Notifications',
      'privacy': 'Privacy',
      'signOut': 'Sign Out',
      'cancel': 'Cancel',
      'save': 'Save',
      'submit': 'Submit',
      'loading': 'Loading...',
      'error': 'An error occurred',
      'retry': 'Retry',
      'welcome': 'Welcome',
      'email': 'Email',
      'password': 'Password',
      'login': 'Log In',
      'signUp': 'Sign Up',
      'forgotPassword': 'Forgot Password?',
      'orContinueWith': 'or continue with',
      'googleSignIn': 'Google',
      'appleSignIn': 'Apple',
      'joinClass': 'Join Class',
      'createClass': 'Create Class',
      'className': 'Class Name',
      'classCode': 'Class Code',
      'assignments': 'Assignments',
      'lessons': 'Lessons',
      'chat': 'Chat',
      'schedule': 'Schedule',
      'leaderboard': 'Leaderboard',
      'noEvents': 'No events scheduled',
      'search': 'Search',
      'aiAssistant': 'AI Assistant',
      'typeMessage': 'Type a message...',
      'dashboard': 'Dashboard',
      'myClasses': 'My Classes',
      'profile': 'Profile',
      'helpFAQ': 'Help & FAQ',
      'chooseAvatar': 'Choose Avatar',
      'semesterAndCurriculum': 'Semester & Curriculum',
      'aboutThisCourse': 'About This Course',
      'courseDescription': 'Course Description',
      'homeworkText': 'Homework Text',
      'files': 'Files',
      'attachments': 'Attachments',
      'done': 'Done',
      'publicationDate': 'Publication Date',
      'teacher': 'Teacher',
      'delete': 'Delete',
      'edit': 'Edit',
      'createEvent': 'Create Event',
      'eventTitle': 'Event Title',
      'eventDescription': 'Event Description',
      'selectDate': 'Select Date',
      'selectTime': 'Select Time',
      'english': 'English',
      'arabic': 'العربية',
      'system': 'System',
    },
    'ar': {
      'appName': 'إنسايت',
      'settings': 'الإعدادات',
      'preferences': 'التفضيلات',
      'darkMode': 'الوضع المظلم',
      'language': 'اللغة',
      'account': 'الحساب',
      'notifications': 'الإشعارات',
      'privacy': 'الخصوصية',
      'signOut': 'تسجيل الخروج',
      'cancel': 'إلغاء',
      'save': 'حفظ',
      'submit': 'إرسال',
      'loading': 'جاري التحميل...',
      'error': 'حدث خطأ',
      'retry': 'إعادة المحاولة',
      'welcome': 'مرحباً',
      'email': 'البريد الإلكتروني',
      'password': 'كلمة المرور',
      'login': 'تسجيل الدخول',
      'signUp': 'إنشاء حساب',
      'forgotPassword': 'نسيت كلمة المرور؟',
      'orContinueWith': 'أو تابع باستخدام',
      'googleSignIn': 'جوجل',
      'appleSignIn': 'أبل',
      'joinClass': 'انضمام لفصل',
      'createClass': 'إنشاء فصل',
      'className': 'اسم الفصل',
      'classCode': 'رمز الفصل',
      'assignments': 'الواجبات',
      'lessons': 'الدروس',
      'chat': 'المحادثة',
      'schedule': 'الجدول',
      'leaderboard': 'لوحة المتصدرين',
      'noEvents': 'لا توجد أحداث مجدولة',
      'search': 'بحث',
      'aiAssistant': 'المساعد الذكي',
      'typeMessage': 'اكتب رسالة...',
      'dashboard': 'لوحة التحكم',
      'myClasses': 'فصولي',
      'profile': 'الملف الشخصي',
      'helpFAQ': 'المساعدة والأسئلة الشائعة',
      'chooseAvatar': 'اختر الصورة الرمزية',
      'semesterAndCurriculum': 'الفصل الدراسي والمنهج',
      'aboutThisCourse': 'حول هذه الدورة',
      'courseDescription': 'وصف الدورة',
      'homeworkText': 'نص الواجب',
      'files': 'الملفات',
      'attachments': 'المرفقات',
      'done': 'تم',
      'publicationDate': 'تاريخ النشر',
      'teacher': 'المعلم',
      'delete': 'حذف',
      'edit': 'تعديل',
      'createEvent': 'إنشاء حدث',
      'eventTitle': 'عنوان الحدث',
      'eventDescription': 'وصف الحدث',
      'selectDate': 'اختر التاريخ',
      'selectTime': 'اختر الوقت',
      'english': 'English',
      'arabic': 'العربية',
      'system': 'النظام',
    },
  };
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      ['en', 'ar'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    final localizations = AppLocalizations(locale);
    await localizations.load();
    return localizations;
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
