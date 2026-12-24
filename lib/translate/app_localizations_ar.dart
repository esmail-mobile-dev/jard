// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get sales => 'المبيعات';

  @override
  String get inventory => 'المخزون';

  @override
  String get salesHistory => 'سجل المبيعات';

  @override
  String get productNotFound => 'المنتج غير موجود';

  @override
  String get productFound => 'المنتج موجود مسبقا';

  @override
  String get totalAmount => 'المبلغ الإجمالي:';

  @override
  String get name => 'الاسم';

  @override
  String get quantity => 'الكمية';

  @override
  String get unitPrice => 'سعر الوحدة';

  @override
  String get subTotal => 'المجموع الفرعي';

  @override
  String get updateItem => 'تعديل العنصر';

  @override
  String get addItem => 'إضافة عنصر';

  @override
  String get done => 'موافق';

  @override
  String get date => 'التاريخ';

  @override
  String get createCategory => 'إنشاء تصنيف';

  @override
  String get categoryName => 'اسم التصنيف';

  @override
  String get add => 'إضافة';

  @override
  String get error => 'حدث خطأ';

  @override
  String get unit => 'حبة';

  @override
  String get carton => 'كرتون';

  @override
  String get details => 'التفاصيل';

  @override
  String get productName => 'اسم المنتج';

  @override
  String get sellingPrice => 'سعر البيع';

  @override
  String get purchasePrice => 'سعر الشراء';

  @override
  String get piecesPerCarton => 'عدد الحبات في الكرتون';

  @override
  String get barcode => 'الباركود';

  @override
  String get scan => 'مسح';

  @override
  String get cancel => 'إلغاء';

  @override
  String get updateProduct => 'تعديل المنتج';

  @override
  String get deleteMessage =>
      'هل أنت متأكد من الحذف؟ لا يمكن التراجع عن هذه العملية.';

  @override
  String get saveExcelMessage =>
      'سيتم تصدير جميع البيانات إلى ملف Excel. هل تريد المتابعة؟';

  @override
  String get saveExcelSuccess => 'تم حفظ ملف Excel بنجاح';

  @override
  String get saveExcelError => 'تعذّر حفظ الملف، حاول مرة أخرى';

  @override
  String get exportFile => 'تصدير الملف';

  @override
  String get importFile => ' استيرادالملف';

  @override
  String get importExcelMessage =>
      'سيتم استبدال جميع البيانات الحالية ببيانات الملف. هل تريد المتابعة؟';

  @override
  String get importExcelSuccess => 'تم استيراد البيانات بنجاح';

  @override
  String get importExcelError => 'فشل استيراد الملف';

  @override
  String get printInvoiceMessage => 'هل تريد طباعة الفاتورة النهائية؟';

  @override
  String get printInvoiceSuccess => 'تمت الطباعة وحفظ الفاتورة في سجل المبيعات';

  @override
  String get emptyInvoiceMessage =>
      'لا يمكن طباعة الفاتورة لعدم وجود منتجات. أضف منتجًا واحدًا على الأقل.';

  @override
  String get changeLanguage => 'تغيير اللغه';
}
