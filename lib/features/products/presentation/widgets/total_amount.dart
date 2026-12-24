import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stockscan/core/local_lang.dart';
import 'package:stockscan/core/utils.dart';
import 'package:stockscan/core/widget/alert.dart';
import 'package:stockscan/features/sale_item/presentation/bloc/sale_item_cubit.dart';
import 'package:stockscan/features/sales/domain/entity/sale.dart';
import 'package:stockscan/features/sales/presentation/bloc/sale_cubit.dart';
import 'package:uuid/uuid.dart';

class TotalAmount extends StatelessWidget {
  const new({super.key});
  void printSaleHistory(BuildContext context, double total) {
    final saleitems = context.read<ListSaleItemes>().state;
    if (saleitems.isEmpty) {
      Navigator.of(context).pop();
      if (context.mounted) {
        Utils.shoSnackbar(context, content: context.tr.emptyInvoiceMessage);
      }
      return;
    }
    final id = Uuid().v4();
    context.read<SaleCubit>().addSale(
      Sale(id: id, totalAmount: total, updateAT: DateTime.now()),
    );

    for (var salitem in saleitems) {
      context.read<SaleItemCubit>().addSaleItem(salitem.copyWith(saleID: id));
    }
    context.read<ListSaleItemes>().reset();
    context.read<SaleTotal>().reset();
    Navigator.of(context).pop();
    if (context.mounted) {
      Utils.shoSnackbar(context, content: context.tr.printInvoiceSuccess);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SaleTotal, double>(
      builder: (context, state) {
        return Card(
          color: Theme.of(context).colorScheme.tertiaryContainer,
          child: Padding(
            padding: EdgeInsets.all(
              MediaQuery.of(context).size.shortestSide * .05,
            ),
            child: Row(
              children: [
                Text("${context.tr.totalAmount} :"),
                Expanded(child: Center(child: Text(state.toString()))),
                IconButton(
                  onPressed: () {
                    Utils.shoAlert(
                      context,
                      child: Alert(
                        message: context.tr.printInvoiceMessage,
                        onPressed: () {
                          printSaleHistory(context, state);
                        },
                      ),
                    );
                  },
                  icon: Icon(Icons.adf_scanner_sharp),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
