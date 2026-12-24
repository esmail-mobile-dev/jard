import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_file_dialog/flutter_file_dialog.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stockscan/core/import_excel.dart';
import 'package:stockscan/core/local_lang.dart';
import 'package:stockscan/core/utils.dart';
import 'package:stockscan/core/widget/alert.dart';
import 'package:stockscan/features/category/presentation/bloc/category_cubit.dart';
import 'package:stockscan/features/products/presentation/bloc/products_cubit.dart';
import 'package:stockscan/features/sale_item/presentation/bloc/sale_item_cubit.dart';
import 'package:stockscan/features/sales/presentation/bloc/sale_cubit.dart';

class ImportExcelButton extends StatefulWidget {
  const ImportExcelButton({super.key});

  @override
  State<ImportExcelButton> createState() => _ImportExcelButtonState();
}

class _ImportExcelButtonState extends State<ImportExcelButton> {
  bool _loading = false;

  void _confirm() {
    Utils.shoAlert(
      context,
      child: Alert(
        message: context.tr.importExcelMessage,
        onPressed: () {
          Navigator.of(context).pop();
          _import();
        },
      ),
    );
  }

  Future<void> _import() async {
    setState(() => _loading = true);
    try {
      final path = await FlutterFileDialog.pickFile(
        params: const OpenFileDialogParams(fileExtensionsFilter: ['xlsx']),
      );
      if (path == null) return;

      await ExcelImportService.import(path);
      if (!mounted) return;

      context.read<CategoryCubit>().getCategory();
      context.read<ProductsCubit>().getProducts();
      context.read<SaleCubit>().getSale();
      context.read<SaleItemCubit>().getSaleItem();

      Utils.shoSnackbar(context, content: context.tr.importExcelSuccess);
    } catch (e, s) {
      debugPrint('Import error: $e');
      debugPrintStack(stackTrace: s);
      if (!mounted) return;
      Utils.shoSnackbar(context, content: context.tr.importExcelError);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _confirm,
      child: Row(
        children: [
          Expanded(child: Text(context.tr.importFile)),
          _loading
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Expanded(child: const Icon(Icons.file_download)),
        ],
      ),
    );
  }
}
