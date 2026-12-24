import 'dart:io';

import 'package:excel_plus/excel_plus.dart';
import 'package:path/path.dart' show join;
import 'package:path_provider/path_provider.dart';
import 'package:stockscan/core/local_data_base.dart';

class ExcelExportService {
  static const Map<String, String> _tables = {
    'Category': 'الأصناف',
    'Products': 'المنتجات',
    'Sales': 'المبيعات',
    'SaleItem': 'تفاصيل المبيعات',
  };

  static Future<File> export() async {
    final db = await DatabaseHelper.instance.database;
    final excel = Excel.createExcel();

    await db.transaction((txn) async {
      for (final entry in _tables.entries) {
        final sheet = excel[entry.value];
        sheet.isRTL = true;

        final info = await txn.rawQuery('PRAGMA table_info(${entry.key})');
        final columns = info.map((c) => c['name'] as String).toList();
        sheet.appendRow(columns.map<CellValue?>(TextCellValue.new).toList());

        final rows = await txn.query(entry.key);
        for (final row in rows) {
          sheet.appendRow(columns.map((c) => _toCell(row[c])).toList());
        }
      }
    });

    excel.setDefaultSheet(_tables.values.first);
    excel.delete('Sheet1');

    final bytes = excel.encode();
    if (bytes == null) throw Exception('');

    final dir = await getTemporaryDirectory();
    final date = DateTime.now().toIso8601String().split('T').first;
    final file = File(join(dir.path, 'backup_$date.xlsx'));
    return file.writeAsBytes(bytes, flush: true);
  }

  static CellValue? _toCell(Object? value) {
    if (value == null) return null;
    if (value is int) return IntCellValue(value);
    if (value is double) return DoubleCellValue(value);
    return TextCellValue(value.toString());
  }
}
