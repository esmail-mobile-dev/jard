import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'translate/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @sales.
  ///
  /// In ar, this message translates to:
  /// **'المبيعات'**
  String get sales;

  /// No description provided for @inventory.
  ///
  /// In ar, this message translates to:
  /// **'المخزون'**
  String get inventory;

  /// No description provided for @salesHistory.
  ///
  /// In ar, this message translates to:
  /// **'سجل المبيعات'**
  String get salesHistory;

  /// No description provided for @productNotFound.
  ///
  /// In ar, this message translates to:
  /// **'المنتج غير موجود'**
  String get productNotFound;

  /// No description provided for @productFound.
  ///
  /// In ar, this message translates to:
  /// **'المنتج موجود مسبقا'**
  String get productFound;

  /// No description provided for @totalAmount.
  ///
  /// In ar, this message translates to:
  /// **'المبلغ الإجمالي:'**
  String get totalAmount;

  /// No description provided for @name.
  ///
  /// In ar, this message translates to:
  /// **'الاسم'**
  String get name;

  /// No description provided for @quantity.
  ///
  /// In ar, this message translates to:
  /// **'الكمية'**
  String get quantity;

  /// No description provided for @unitPrice.
  ///
  /// In ar, this message translates to:
  /// **'سعر الوحدة'**
  String get unitPrice;

  /// No description provided for @subTotal.
  ///
  /// In ar, this message translates to:
  /// **'المجموع الفرعي'**
  String get subTotal;

  /// No description provided for @updateItem.
  ///
  /// In ar, this message translates to:
  /// **'تعديل العنصر'**
  String get updateItem;

  /// No description provided for @addItem.
  ///
  /// In ar, this message translates to:
  /// **'إضافة عنصر'**
  String get addItem;

  /// No description provided for @done.
  ///
  /// In ar, this message translates to:
  /// **'موافق'**
  String get done;

  /// No description provided for @date.
  ///
  /// In ar, this message translates to:
  /// **'التاريخ'**
  String get date;

  /// No description provided for @createCategory.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء تصنيف'**
  String get createCategory;

  /// No description provided for @categoryName.
  ///
  /// In ar, this message translates to:
  /// **'اسم التصنيف'**
  String get categoryName;

  /// No description provided for @add.
  ///
  /// In ar, this message translates to:
  /// **'إضافة'**
  String get add;

  /// No description provided for @error.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ'**
  String get error;

  /// No description provided for @unit.
  ///
  /// In ar, this message translates to:
  /// **'حبة'**
  String get unit;

  /// No description provided for @carton.
  ///
  /// In ar, this message translates to:
  /// **'كرتون'**
  String get carton;

  /// No description provided for @details.
  ///
  /// In ar, this message translates to:
  /// **'التفاصيل'**
  String get details;

  /// No description provided for @productName.
  ///
  /// In ar, this message translates to:
  /// **'اسم المنتج'**
  String get productName;

  /// No description provided for @sellingPrice.
  ///
  /// In ar, this message translates to:
  /// **'سعر البيع'**
  String get sellingPrice;

  /// No description provided for @purchasePrice.
  ///
  /// In ar, this message translates to:
  /// **'سعر الشراء'**
  String get purchasePrice;

  /// No description provided for @piecesPerCarton.
  ///
  /// In ar, this message translates to:
  /// **'عدد الحبات في الكرتون'**
  String get piecesPerCarton;

  /// No description provided for @barcode.
  ///
  /// In ar, this message translates to:
  /// **'الباركود'**
  String get barcode;

  /// No description provided for @scan.
  ///
  /// In ar, this message translates to:
  /// **'مسح'**
  String get scan;

  /// No description provided for @cancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get cancel;

  /// No description provided for @updateProduct.
  ///
  /// In ar, this message translates to:
  /// **'تعديل المنتج'**
  String get updateProduct;

  /// No description provided for @deleteMessage.
  ///
  /// In ar, this message translates to:
  /// **'هل أنت متأكد من الحذف؟ لا يمكن التراجع عن هذه العملية.'**
  String get deleteMessage;

  /// No description provided for @saveExcelMessage.
  ///
  /// In ar, this message translates to:
  /// **'سيتم تصدير جميع البيانات إلى ملف Excel. هل تريد المتابعة؟'**
  String get saveExcelMessage;

  /// No description provided for @saveExcelSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ ملف Excel بنجاح'**
  String get saveExcelSuccess;

  /// No description provided for @saveExcelError.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر حفظ الملف، حاول مرة أخرى'**
  String get saveExcelError;

  /// No description provided for @exportFile.
  ///
  /// In ar, this message translates to:
  /// **'تصدير الملف'**
  String get exportFile;

  /// No description provided for @importFile.
  ///
  /// In ar, this message translates to:
  /// **' استيرادالملف'**
  String get importFile;

  /// No description provided for @importExcelMessage.
  ///
  /// In ar, this message translates to:
  /// **'سيتم استبدال جميع البيانات الحالية ببيانات الملف. هل تريد المتابعة؟'**
  String get importExcelMessage;

  /// No description provided for @importExcelSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم استيراد البيانات بنجاح'**
  String get importExcelSuccess;

  /// No description provided for @importExcelError.
  ///
  /// In ar, this message translates to:
  /// **'فشل استيراد الملف'**
  String get importExcelError;

  /// No description provided for @printInvoiceMessage.
  ///
  /// In ar, this message translates to:
  /// **'هل تريد طباعة الفاتورة النهائية؟'**
  String get printInvoiceMessage;

  /// No description provided for @printInvoiceSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تمت الطباعة وحفظ الفاتورة في سجل المبيعات'**
  String get printInvoiceSuccess;

  /// No description provided for @emptyInvoiceMessage.
  ///
  /// In ar, this message translates to:
  /// **'لا يمكن طباعة الفاتورة لعدم وجود منتجات. أضف منتجًا واحدًا على الأقل.'**
  String get emptyInvoiceMessage;

  /// No description provided for @changeLanguage.
  ///
  /// In ar, this message translates to:
  /// **'تغيير اللغه'**
  String get changeLanguage;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
