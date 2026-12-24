// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get sales => 'Sales';

  @override
  String get inventory => 'Inventory';

  @override
  String get salesHistory => 'Sales History';

  @override
  String get productNotFound => 'Product not found';

  @override
  String get productFound => 'Product already exists';

  @override
  String get totalAmount => 'Total amount:';

  @override
  String get name => 'Name';

  @override
  String get quantity => 'Quantity';

  @override
  String get unitPrice => 'Unit price';

  @override
  String get subTotal => 'Subtotal';

  @override
  String get updateItem => 'Update item';

  @override
  String get addItem => 'Add item';

  @override
  String get done => 'Done';

  @override
  String get date => 'Date';

  @override
  String get createCategory => 'Create category';

  @override
  String get categoryName => 'Category name';

  @override
  String get add => 'Add';

  @override
  String get error => 'Something went wrong';

  @override
  String get unit => 'Unit';

  @override
  String get carton => 'Carton';

  @override
  String get details => 'Details';

  @override
  String get productName => 'Product name';

  @override
  String get sellingPrice => 'Selling price';

  @override
  String get purchasePrice => 'Purchase price';

  @override
  String get piecesPerCarton => 'Pieces per carton';

  @override
  String get barcode => 'Barcode';

  @override
  String get scan => 'Scan';

  @override
  String get cancel => 'Cancel';

  @override
  String get updateProduct => 'Update product';

  @override
  String get deleteMessage =>
      'Are you sure you want to delete this? This action cannot be undone.';

  @override
  String get saveExcelMessage =>
      'All data will be exported to an Excel file. Continue?';

  @override
  String get saveExcelSuccess => 'Excel file saved successfully';

  @override
  String get saveExcelError => 'Couldn\'t save the file. Please try again.';

  @override
  String get exportFile => 'export File';

  @override
  String get importFile => 'import File';

  @override
  String get importExcelMessage =>
      'All current data will be replaced with the file\'s data. Continue?';

  @override
  String get importExcelSuccess => 'Data imported successfully';

  @override
  String get importExcelError => 'Failed to import file';

  @override
  String get printInvoiceMessage => 'Do you want to print the final invoice?';

  @override
  String get printInvoiceSuccess =>
      'Invoice printed and saved to Sales History';

  @override
  String get emptyInvoiceMessage =>
      'Can\'t print an invoice with no products. Add at least one product.';

  @override
  String get changeLanguage => 'Change Language';
}
