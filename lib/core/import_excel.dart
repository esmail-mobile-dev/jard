import 'dart:io';

import 'package:excel_plus/excel_plus.dart';
import 'package:stockscan/core/local_data_base.dart';

class ExcelImportService {
  static const Map<String, String> _tables = {
    'Category': 'الأصناف',
    'Products': 'المنتجات',
    'Sales': 'المبيعات',
    'SaleItem': 'تفاصيل المبيعات',
  };

  static Future<void> import(String path) async {
    final excel = Excel.decodeBytes(await File(path).readAsBytes());

    for (final name in _tables.values) {
      final sheet = excel.tables[name];
      if (sheet == null || sheet.rows.isEmpty) {
        throw FormatException('');
      }
    }

    final db = await DatabaseHelper.instance.database;

    await db.transaction((txn) async {
      for (final table in _tables.keys.toList().reversed) {
        await txn.delete(table);
      }

      for (final entry in _tables.entries) {
        final rows = excel.tables[entry.value]!.rows;

        final info = await txn.rawQuery('PRAGMA table_info(${entry.key})');
        final dbColumns = info.map((c) => c['name'] as String).toSet();

        final headers = rows.first
            .map((c) => c?.value?.toString().trim())
            .toList();

        if (!headers.any(dbColumns.contains)) {
          throw FormatException('');
        }

        for (final row in rows.skip(1)) {
          final data = <String, Object?>{};

          for (var i = 0; i < headers.length && i < row.length; i++) {
            final column = headers[i];
            final value = _fromCell(row[i]?.value);
            if (column != null && dbColumns.contains(column) && value != null) {
              data[column] = value;
            }
          }

          if (data.isNotEmpty) await txn.insert(entry.key, data);
        }
      }
    });
  }

  static Object? _fromCell(CellValue? value) {
    return switch (value) {
      null => null,
      IntCellValue() => value.value,
      DoubleCellValue() => value.value,
      BoolCellValue() => value.value ? 1 : 0,
      DateCellValue() => value.asDateTimeLocal().toIso8601String(),
      DateTimeCellValue() => value.asDateTimeLocal().toIso8601String(),
      _ => value.toString(),
    };
  }
}
