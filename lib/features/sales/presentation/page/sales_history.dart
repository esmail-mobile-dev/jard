import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:stockscan/core/local_lang.dart';
import 'package:stockscan/core/utils.dart';
import 'package:stockscan/features/sale_item/presentation/bloc/sale_item_cubit.dart';
import 'package:stockscan/features/sales/presentation/bloc/sale_cubit.dart';
import 'package:stockscan/features/sales/presentation/widgets/sale_history_table.dart';

class SalesHistory extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text(context.tr.salesHistory)),
      body: BlocBuilder<SaleItemCubit, SaleItemState>(
        builder: (context, salitemState) => BlocBuilder<SaleCubit, SaleState>(
          builder: (context, saleState) => ListView.builder(
            itemCount: saleState.sales.length,
            itemBuilder: (BuildContext context, int index) {
              final sale = saleState.sales[index];
              return Card(
                elevation: 5,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Card(
                        elevation: 5,
                        color: Theme.of(context).colorScheme.primaryContainer,

                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(sale.totalAmount.toString()),
                        ),
                      ),
                      Expanded(
                        child: Center(
                          child: Text(
                            DateFormat('yyyy/MM/dd HH:mm')
                                .format(sale.updateAT.toLocal()),
                            textDirection: ui.TextDirection.ltr,
                          ),
                        ),
                      ),
                      Card(
                        elevation: 5,
                        color: Theme.of(context).colorScheme.primaryContainer,

                        child: IconButton(
                          onPressed: () {
                            final salitems = salitemState.saleItemes
                                .where((element) => element.saleID == sale.id)
                                .toList();
                            Utils.showButtomSheet(
                              context,
                              child: SaleHistoryTable(
                                salitems: salitems,
                                sale: sale,
                              ),
                            );
                          },
                          icon: Icon(Icons.more_horiz_outlined),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
