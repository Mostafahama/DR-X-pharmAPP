import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final localeProvider = StateProvider<Locale>((ref) => const Locale('en'));

class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const _localizedValues = <String, Map<String, String>>{
    'en': {
      // General
      'dr_x': 'Dr.X',
      'clinical_pharmacy': 'CLINICAL PHARMACY',
      'requests': 'REQUESTS',
      'activity': 'ACTIVITY',
      'dispense': 'DISPENSE',
      'chat': 'CHAT',
      'logout': 'LOGOUT',
      
      // Home Shell / Dashboard
      'pending_requests': 'Pending Requests',
      'search_patient': 'Search by patient name or ID...',
      'urgent': 'URGENT',
      'new_badge': 'NEW',
      'view_details': 'View Details',
      'shift': 'SHIFT',
      'day': 'DAY',
      'lead_pharmacist': 'Lead Pharmacist',
      
      // Chat
      'clinical_chat': 'Clinical Chat',
      'chat_subtitle': 'Direct messages with prescribing doctors',
      'search_conversations': 'Search conversations...',
      'today': 'Today',
      'online': 'Online',
      'internal_medicine': 'Internal Medicine',
      'type_update': 'Type clinical update...',
      'out_of_stock': 'Out of stock',
      'suggest_alt': 'Suggest alternative',
      'partial_avail': 'Partial available',
      
      // Activity
      'activity_log': 'Activity Log',
      'activity_subtitle': 'Recent prescriptions and dispensations',
      'filter_activities': 'Filter activities...',
      'dispensed': 'DISPENSED',
      'accepted': 'ACCEPTED',
      'canceled': 'CANCELED',
      'pending': 'PENDING',
      'details': 'Details',
      'medication_dispensed': 'Medication Dispensed',
      'prescription_accepted': 'Prescription Accepted',
      'request_canceled': 'Request Canceled',
      'prescription_pending': 'Prescription Pending',
      
      // Prescription Modal
      'prescription_details': 'Prescription Details',
      'patient_name': 'Patient Name',
      'id_number': 'ID Number',
      'prescribing_physician': 'Prescribing Physician',
      'date_issued': 'Date Issued',
      'medications': 'Medications',
      'full': 'Full',
      'partially': 'Partially',
      'qty': 'Qty',
      'send_feedback': 'Send feedback',
      
      // Scan / Dispense
      'scan_prescription': 'Scan Prescription',
      'scan_subtitle': 'Position barcode within the frame',
      'align_barcode': 'Align barcode within frame to scan',
      'scanning': 'Scanning...',
      'enter_code_manually': 'Enter Code Manually',
      'scan_success': 'Scan Successful',
      'verifying': 'Verifying...',
      'ready_to_dispense': 'Ready to Dispense',
      'items_verified': 'items verified',
      'complete_dispensation': 'Complete Dispensation',
      'mark_as_dispensed': 'Mark as Dispensed',
      'print_receipt': 'Print Receipt',
      
      // Auth / Login
      'welcome_back': 'Welcome Back',
      'login_subtitle': 'Secure access to your pharmacy portal',
      'pharmacy_id': 'PHARMACY ID',
      'enter_id': 'Enter your 6-digit ID',
      'pin_code': 'PIN CODE',
      'enter_pin': 'Enter your PIN',
      'login_btn': 'SECURE LOGIN',
      'or_use_biometrics': 'Or use biometrics',
      'face_id': 'Face ID',
      'touch_id': 'Touch ID',
      
      // Time ago
      'just_now': 'just now',
      'min_ago': 'min ago',
      'hour_ago': 'hour ago',
      'hours_ago': 'hours ago',
      'yesterday': 'Yesterday',
      'days_ago': 'days ago',
      
      // Additional missing strings
      'help': 'Help',
      'welcome_back_doctor': 'Welcome Back,\nDoctor',
      'secure_biometric_verification': 'Secure biometric verification required for\naccess to the clinical portal.',
      'email_or_id': 'Email or Physician ID',
      'eg_id': 'e.g. DR-44920',
      'password': 'PASSWORD',
      'forgot_password': 'FORGOT PASSWORD?',
      'sign_in': 'Sign In',
      'sign_in_biometrics': 'SIGN IN WITH BIOMETRICS',
      'create_new_account': 'Create New Practitioner Account',
      'secure_environment': 'SECURE HIPAA COMPLIANT ENVIRONMENT',
      'privacy_notice': 'All information is protected and privacy reserved.\nUnauthorized access is strictly prohibited.',
      'no_activity': 'No Activity Found',
      'no_activity_subtitle': 'Your prescription history will appear here',
      'prescription_activity': 'Prescription Activity',
      'filter_activity': 'Filter activity by patient or action...',
      'prescription_id': 'Prescription ID',
      'take_action': 'Take Action',
      'reason': 'Reason',
      'prescription': 'Prescription',
      'status': 'Status',
      'time': 'Time',
      'date': 'Date',
      'close_dialog': 'Close',
      'no_requests': 'No Pending Requests',
      'no_requests_subtitle': 'All prescriptions have been processed',
      'search_requests': 'Search by patient name or ID...',
      'patient_id': 'ID',
      'responds_in': 'Responds in',
      'prescription_received': 'Prescription Received',
      'prescribing_doctor': 'Prescribing Doctor',
      'name': 'Name',
      'specialty': 'Specialty',
      'patient': 'Patient',
      'age': 'Age',
      'years': 'years',
      'phone': 'Phone',
      'prescribed_medications': 'PRESCRIBED MEDICATIONS',
      'summary': 'Summary',
      'available': 'available',
      'cancel_dismiss': 'Cancel / Dismiss',
      'dismiss_prescription': 'Dismiss Prescription?',
      'dismiss_warning': 'Closing without submitting will forfeit this prescription opportunity.',
      'stay': 'Stay',
      'dismiss': 'Dismiss',
      'response_submitted': 'Response Submitted!',
      'doctor_notified': 'The doctor has been notified.',
      'time_remaining': 'TIME REMAINING',
      'egp_ea': 'EGP ea.',
      'avail': 'Avail.',
      'n_a': 'N/A',
      'confirm_response': 'Confirm Response',
      'confirm_submit_availability_prefix': 'You are submitting availability for',
      'confirm_submit_availability_suffix': 'medications. The doctor will be notified immediately.',
      'of': 'of',
      'review': 'Review',
      'confirm': 'Confirm',
      'view_record': 'View Record',
      
      // People Names
      'dr_ahmed_mansour': 'Dr. Ahmed Mansour',
      'yasser_arafat': 'Yasser Arafat',
      'dr_layla_hassan': 'Dr. Layla Hassan',
      'amira_haddad': 'Amira Haddad',
      'dr_karim_youssef': 'Dr. Karim Youssef',
      'mahmoud_tareq': 'Mahmoud Tareq',
      'dr_nadia_saleh': 'Dr. Nadia Saleh',
      'esraa_nasser': 'Esraa Nasser',
      'layla_saeed': 'Layla Saeed',
      'tareq_abdullah': 'Tareq Abdullah',
      'sara_mohamed': 'Sara Mohamed',
      'omar_al_farouq': 'Omar Al-Farouq',
      'nour_hassan': 'Nour Hassan',
      'karim_mostafa': 'Karim Mostafa',
      'dr_sarah_chen': 'Dr. Sarah Chen',
      
      // Specialties
      'cardiology': 'Cardiology',
      'orthopedics': 'Orthopedics',
      'dermatology': 'Dermatology',
    },
    'ar': {
      // General
      'dr_x': 'Dr.X',
      'clinical_pharmacy': 'الصيدلية السريرية',
      'requests': 'الطلبات',
      'activity': 'النشاط',
      'dispense': 'صرف الأدوية',
      'chat': 'المحادثة',
      'logout': 'تسجيل خروج',
      
      // Home Shell / Dashboard
      'pending_requests': 'الطلبات المعلقة',
      'search_patient': 'البحث باسم المريض أو رقمه...',
      'urgent': 'عاجل',
      'new_badge': 'جديد',
      'view_details': 'عرض التفاصيل',
      'shift': 'المناوبة',
      'day': 'صباحي',
      'lead_pharmacist': 'صيدلي مسؤول',
      
      // Chat
      'clinical_chat': 'المحادثة السريرية',
      'chat_subtitle': 'رسائل مباشرة مع الأطباء',
      'search_conversations': 'البحث في المحادثات...',
      'today': 'اليوم',
      'online': 'متصل',
      'internal_medicine': 'طب باطني',
      'type_update': 'اكتب تحديثاً طبياً...',
      'out_of_stock': 'غير متوفر',
      'suggest_alt': 'اقتراح بديل',
      'partial_avail': 'متوفر جزئياً',
      
      // Activity
      'activity_log': 'سجل النشاط',
      'activity_subtitle': 'أحدث الوصفات الطبية وعمليات الصرف',
      'filter_activities': 'تصفية الأنشطة...',
      'dispensed': 'تم الصرف',
      'accepted': 'مقبول',
      'canceled': 'ملغى',
      'pending': 'قيد الانتظار',
      'details': 'التفاصيل',
      'medication_dispensed': 'تم صرف الدواء',
      'prescription_accepted': 'تم قبول الوصفة',
      'request_canceled': 'تم إلغاء الطلب',
      'prescription_pending': 'الوصفة قيد الانتظار',
      
      // Prescription Modal
      'prescription_details': 'تفاصيل الوصفة الطبية',
      'patient_name': 'اسم المريض',
      'id_number': 'رقم الهوية',
      'prescribing_physician': 'الطبيب المعالج',
      'date_issued': 'تاريخ الإصدار',
      'medications': 'الأدوية',
      'full': 'الكل',
      'partially': 'جزئي',
      'qty': 'الكمية',
      'send_feedback': 'إرسال الرد',
      
      // Scan / Dispense
      'scan_prescription': 'مسح الوصفة الطبية',
      'scan_subtitle': 'ضع الباركود داخل الإطار',
      'align_barcode': 'قم بمحاذاة الباركود داخل الإطار للمسح',
      'scanning': 'جاري المسح...',
      'enter_code_manually': 'إدخال الرمز يدوياً',
      'scan_success': 'نجاح المسح',
      'verifying': 'جاري التحقق...',
      'ready_to_dispense': 'جاهز للصرف',
      'items_verified': 'عناصر تم التحقق منها',
      'complete_dispensation': 'إتمام عملية الصرف',
      'mark_as_dispensed': 'تحديد كتم الصرف',
      'print_receipt': 'طباعة الإيصال',
      
      // Auth / Login
      'welcome_back': 'مرحباً بعودتك',
      'login_subtitle': 'تسجيل دخول آمن لبوابة الصيدلية',
      'pharmacy_id': 'رقم الصيدلية',
      'enter_id': 'أدخل رقمك المكون من 6 أرقام',
      'pin_code': 'الرمز السري',
      'enter_pin': 'أدخل الرمز السري',
      'login_btn': 'تسجيل دخول آمن',
      'or_use_biometrics': 'أو استخدم البصمة',
      'face_id': 'بصمة الوجه',
      'touch_id': 'بصمة الإصبع',
      
      // Time ago
      'just_now': 'الآن',
      'min_ago': 'دقيقة مضت',
      'hour_ago': 'ساعة مضت',
      'hours_ago': 'ساعات مضت',
      'yesterday': 'أمس',
      'days_ago': 'أيام مضت',
      
      // Additional missing strings
      'help': 'مساعدة',
      'welcome_back_doctor': 'مرحباً بعودتك،\nيا دكتور',
      'secure_biometric_verification': 'مطلوب التحقق البيومتري الآمن\nللوصول إلى البوابة السريرية.',
      'email_or_id': 'البريد الإلكتروني أو رقم الطبيب',
      'eg_id': 'مثال: DR-44920',
      'password': 'كلمة المرور',
      'forgot_password': 'هل نسيت كلمة المرور؟',
      'sign_in': 'تسجيل الدخول',
      'sign_in_biometrics': 'تسجيل الدخول بالبصمة',
      'create_new_account': 'إنشاء حساب ممارس جديد',
      'secure_environment': 'بيئة آمنة متوافقة مع HIPAA',
      'privacy_notice': 'جميع المعلومات محمية والخصوصية محفوظة.\nيُمنع الدخول غير المصرح به منعاً باتاً.',
      'no_activity': 'لا يوجد نشاط',
      'no_activity_subtitle': 'سيظهر سجل الوصفات الطبية هنا',
      'prescription_activity': 'نشاط الوصفات الطبية',
      'filter_activity': 'تصفية النشاط حسب المريض أو الإجراء...',
      'prescription_id': 'رقم الوصفة',
      'take_action': 'اتخاذ إجراء',
      'reason': 'السبب',
      'prescription': 'الوصفة الطبية',
      'status': 'الحالة',
      'time': 'الوقت',
      'date': 'التاريخ',
      'close_dialog': 'إغلاق',
      'no_requests': 'لا توجد طلبات معلقة',
      'no_requests_subtitle': 'تمت معالجة جميع الوصفات الطبية',
      'search_requests': 'البحث باسم المريض أو رقمه...',
      'patient_id': 'رقم المريض',
      'responds_in': 'الرد خلال',
      'prescription_received': 'تم استلام الوصفة',
      'prescribing_doctor': 'الطبيب المعالج',
      'name': 'الاسم',
      'specialty': 'التخصص',
      'patient': 'المريض',
      'age': 'العمر',
      'years': 'سنوات',
      'phone': 'الهاتف',
      'prescribed_medications': 'الأدوية الموصوفة',
      'summary': 'الملخص',
      'available': 'متوفر',
      'cancel_dismiss': 'إلغاء / تجاهل',
      'dismiss_prescription': 'تجاهل الوصفة الطبية؟',
      'dismiss_warning': 'الإغلاق بدون إرسال سيؤدي إلى فقدان فرصة صرف هذه الوصفة.',
      'stay': 'بقاء',
      'dismiss': 'تجاهل',
      'response_submitted': 'تم إرسال الرد!',
      'doctor_notified': 'تم إشعار الطبيب.',
      'time_remaining': 'الوقت المتبقي',
      'egp_ea': 'ج.م للوحدة',
      'avail': 'متوفر',
      'n_a': 'غير متوفر',
      'confirm_response': 'تأكيد الرد',
      'confirm_submit_availability_prefix': 'أنت تقوم بتأكيد توفر',
      'confirm_submit_availability_suffix': 'أدوية. سيتم إشعار الطبيب فوراً.',
      'of': 'من أصل',
      'review': 'مراجعة',
      'confirm': 'تأكيد',
      'view_record': 'عرض السجل',
      
      // People Names
      'dr_ahmed_mansour': 'د. أحمد منصور',
      'yasser_arafat': 'ياسر عرفات',
      'dr_layla_hassan': 'د. ليلى حسن',
      'amira_haddad': 'أميرة حداد',
      'dr_karim_youssef': 'د. كريم يوسف',
      'mahmoud_tareq': 'محمود طارق',
      'dr_nadia_saleh': 'د. نادية صالح',
      'esraa_nasser': 'إسراء ناصر',
      'layla_saeed': 'ليلى سعيد',
      'tareq_abdullah': 'طارق عبد الله',
      'sara_mohamed': 'سارة محمد',
      'omar_al_farouq': 'عمر الفاروق',
      'nour_hassan': 'نور حسن',
      'karim_mostafa': 'كريم مصطفى',
      'dr_sarah_chen': 'د. سارة تشن',
      
      // Specialties
      'cardiology': 'طب القلب',
      'orthopedics': 'طب العظام',
      'dermatology': 'طب الأمراض الجلدية',
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? 
           _localizedValues['en']?[key] ?? 
           key;
  }
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'ar'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}

extension TranslateExtension on BuildContext {
  String tr(String key) => AppLocalizations.of(this).translate(key);
}
