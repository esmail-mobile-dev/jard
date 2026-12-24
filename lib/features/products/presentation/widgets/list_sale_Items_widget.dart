import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stockscan/core/local_lang.dart';
import 'package:stockscan/core/utils.dart';
import 'package:stockscan/features/products/presentation/widgets/dialog_update_saleItem.dart';
import 'package:stockscan/features/sale_item/domain/entity/sale_item.dart';
import 'package:stockscan/features/sale_item/presentation/bloc/sale_item_cubit.dart';

class ListSaleItemsWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ListSaleItemes, List<SaleItem>>(
      builder: (context, saleItemState) => SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            columnSpacing: MediaQuery.of(context).size.shortestSide * .04,
            border: TableBorder(
              borderRadius: BorderRadius.circular(10),
              top: BorderSide(
                color: Theme.of(context).colorScheme.primaryContainer,
              ),
              bottom: BorderSide(
                color: Theme.of(context).colorScheme.primaryContainer,
              ),
            ),
            dataRowColor: WidgetStatePropertyAll(
              Theme.of(context).colorScheme.primary,
            ),
            columns: [
              DataColumn(label: Text(context.tr.name)),
              DataColumn(label: Text(context.tr.unit)),
              DataColumn(label: Text(context.tr.unitPrice)),
              DataColumn(label: Text(context.tr.subTotal)),
              DataColumn(label: Text(context.tr.details)),
            ],
            rows: [
              ...List.generate(saleItemState.length, (indexProduct) {
                final salitem = saleItemState[indexProduct];
                return DataRow(
                  cells: [
                    DataCell(
                      onTap: () {},
                      Text(
                        salitem.productName,
                        style: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(color: Colors.white),
                      ),
                    ),
                    DataCell(
                      Text(
                        salitem.quantity.toString(),
                        style: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(color: Colors.white),
                      ),
                    ),
                    DataCell(
                      Text(
                        salitem.unitPrice.toString(),
                        style: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(color: Colors.white),
                      ),
                    ),
                    DataCell(
                      Text(
                        salitem.subTotal.toString(),
                        style: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(color: Colors.white),
                      ),
                    ),

                    DataCell(
                      onTap: () {
                        Utils.showButtomSheet(
                          context,
                          child: DialogUpdateSaleItem(saleItem: salitem),
                        );
                      },
                      Icon(
                        Icons.more_horiz,
                        color: Theme.of(context).colorScheme.primaryContainer,
                      ),
                    ),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
