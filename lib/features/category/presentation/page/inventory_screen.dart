import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stockscan/core/local_lang.dart';
import 'package:stockscan/core/utils.dart';
import 'package:stockscan/core/widget/export_excel_button.dart';
import 'package:stockscan/core/widget/import_excel_button.dart';
import 'package:stockscan/features/category/presentation/bloc/category_cubit.dart';
import 'package:stockscan/features/category/presentation/widgets/category_dialog.dart';
import 'package:stockscan/features/category/presentation/widgets/inventory_table.dart';

class InventoryScreen extends StatelessWidget {
  const new({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: PopupMenuButton(
          color: Theme.of(context).colorScheme.secondaryContainer,
          itemBuilder: (context) => [
            PopupMenuItem(
              child: PopupMenuItem(
                onTap: () {
                  Utils.showButtomSheet(context, child: CategoryDialog());
                },
                child: Row(
                  children: [
                    Expanded(child: Text(context.tr.createCategory)),
                    Expanded(child: Icon(Icons.add)),
                  ],
                ),
              ),
            ),
            PopupMenuItem(child: ExportExcelButton()),
            PopupMenuItem(child: ImportExcelButton()),
            PopupMenuItem(
              child: PopupMenuItem(
                onTap: () {
                  context.read<LocaleCubit>().toggle();
                },
                child: Row(
                  children: [
                    Expanded(child: Text(context.tr.changeLanguage)),
                    Expanded(child: Icon(Icons.language)),
                  ],
                ),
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
