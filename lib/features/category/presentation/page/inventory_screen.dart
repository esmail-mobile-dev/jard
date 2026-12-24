import 'package:flutter_file_dialog/flutter_file_dialog.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stockscan/core/export_excel.dart';
import 'package:stockscan/core/import_excel.dart';
import 'package:stockscan/core/local_lang.dart';
import 'package:stockscan/core/utils.dart';
import 'package:stockscan/core/widget/alert.dart';
import 'package:stockscan/features/category/presentation/bloc/category_cubit.dart';
import 'package:stockscan/features/category/presentation/widgets/category_dialog.dart';
import 'package:stockscan/features/category/presentation/widgets/inventory_table.dart';
import 'package:stockscan/features/products/presentation/bloc/products_cubit.dart';
import 'package:stockscan/features/sale_item/presentation/bloc/sale_item_cubit.dart';
import 'package:stockscan/features/sales/presentation/bloc/sale_cubit.dart';

class InventoryScreen extends StatelessWidget {
  const new({super.key});
  void confirmExport(BuildContext context) {
    Utils.shoAlert(
      context,
      child: Alert(
        message: context.tr.saveExcelMessage,
        onPressed: () {
          Navigator.of(context).pop();
          _export(context);
        },
      ),
    );
  }

  Future<void> _export(BuildContext context) async {
    try {
      final file = await ExcelExportService.export();
      final savedPath = await FlutterFileDialog.saveFile(
        params: SaveFileDialogParams(sourceFilePath: file.path),
      );
      if (!context.mounted || savedPath == null) return;

      Utils.shoSnackbar(context, content: context.tr.saveExcelSuccess);
    } catch (e) {
      if (!context.mounted) return;
      Utils.shoSnackbar(context, content: context.tr.saveExcelError);
    } finally {
      if (context.mounted) {}
    }
  }

  void confirmImport(BuildContext context) {
    Utils.shoAlert(
      context,
      child: Alert(
        message: context.tr.importExcelMessage,
        onPressed: () {
          Navigator.of(context).pop();
          _import(context);
        },
      ),
    );
  }

  Future<void> _import(BuildContext context) async {
    try {
      final path = await FlutterFileDialog.pickFile(
        params: const OpenFileDialogParams(fileExtensionsFilter: ['xlsx']),
      );
      if (path == null) return;

      await ExcelImportService.import(path);
      if (!context.mounted) return;

      context.read<CategoryCubit>().getCategory();
      context.read<ProductsCubit>().getProducts();
      context.read<SaleCubit>().getSale();
      context.read<SaleItemCubit>().getSaleItem();

      Utils.shoSnackbar(context, content: context.tr.importExcelSuccess);
    } catch (e, s) {
      debugPrint('Import error: $e');
      debugPrintStack(stackTrace: s);
      if (!context.mounted) return;
      Utils.shoSnackbar(context, content: context.tr.importExcelError);
    } finally {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: PopupMenuButton(
          color: Theme.of(context).colorScheme.secondaryContainer,
          itemBuilder: (context) => [
            PopupMenuItem(
              onTap: () {
                Utils.showButtomSheet(context, child: CategoryDialog());
              },
              child: Row(
                children: [
                  Expanded(child: Text(context.tr.createCategory)),
                  Expanded(child: const Icon(Icons.add)),
                ],
              ),
            ),
            PopupMenuItem(
              onTap: () {
                confirmExport(context);
              },
              child: Row(
                children: [
                  Expanded(child: Text(context.tr.exportFile)),
                  Expanded(child: const Icon(Icons.file_upload)),
                ],
              ),
            ),
            PopupMenuItem(
              onTap: () => confirmImport(context),
              child: Row(
                children: [
                  Expanded(child: Text(context.tr.importFile)),
                  Expanded(child: const Icon(Icons.file_download)),
                ],
              ),
            ),
            PopupMenuItem(
              onTap: () {
                context.read<LocaleCubit>().toggle();
              },
              child: Row(
                children: [
                  Expanded(child: Text(context.tr.changeLanguage)),
                  Expanded(child: const Icon(Icons.language)),
                ],
              ),
            ),
          ],
        ),

        centerTitle: true,
        title: Text(context.tr.inventory),
      ),
      body: BlocBuilder<CategoryCubit, CategoryState>(
        builder: (context, categoryState) {
          if (categoryState.loading) {
            return Center(child: CircularProgressIndicator());
          }
          if (categoryState.error != null) {
            return Center(
              child: Center(
                child: Text(categoryState.error ?? context.tr.error),
              ),
            );
          }
          return IventroryTable(categoryState: categoryState);
        },
      ),
    );
  }
}
