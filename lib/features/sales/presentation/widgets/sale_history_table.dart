import 'package:material_ui/material_ui.dart';
import 'package:stockscan/core/local_lang.dart';
import 'package:stockscan/features/sale_item/domain/entity/sale_item.dart';
import 'package:stockscan/features/sales/domain/entity/sale.dart';

class SaleHistoryTable extends StatelessWidget {
  const new({super.key, required this.salitems, required this.sale});

  final List<SaleItem> salitems;
  final Sale sale;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columnSpacing: MediaQuery.of(context).size.shortestSide * .05,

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
                  DataColumn(
                    label: Text(
                      context.tr.productName,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.tertiaryContainer,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      context.tr.quantity,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.tertiaryContainer,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      context.tr.unitPrice,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.tertiaryContainer,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      context.tr.subTotal,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.tertiaryContainer,
                      ),
                    ),
                  ),
                ],
                rows: [
                  ...List.generate(salitems.length, (indexProduct) {
                    final salitem = salitems[indexProduct];

                    return DataRow(
                      cells: [
                        DataCell(
                          onTap: () {},
                          Text(
                            salitem.productName,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMediumEmphasized,
                          ),
                        ),
                        DataCell(
                          Text(
                            salitem.quantity.toString(),
                            style: Theme.of(context)
                                .textTheme
                                .bodyMediumEmphasized,
                          ),
                        ),
                        DataCell(
                          Text(
                            salitem.unitPrice.toString(),
                            style: Theme.of(context)
                                .textTheme
                                .bodyMediumEmphasized,
                          ),
                        ),
                        DataCell(
                          Text(
                            salitem.subTotal.toString(),
                            style: Theme.of(context)
                                .textTheme
                                .bodyMediumEmphasized,
                          ),
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
        Card(
          margin: const EdgeInsets.all(10),
          color: Theme.of(context).colorScheme.tertiaryContainer,

          child: Padding(
            padding: EdgeInsets.all(
              MediaQuery.of(context).size.shortestSide * .05,
            ),
            child: Row(
              spacing: MediaQuery.of(context).size.shortestSide * .05,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(context.tr.totalAmount),
                Text(sale.totalAmount.toString()),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
