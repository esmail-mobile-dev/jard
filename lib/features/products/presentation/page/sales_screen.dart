import 'package:material_ui/material_ui.dart';
import 'package:stockscan/core/local_lang.dart';
import 'package:stockscan/features/products/presentation/widgets/list_sale_Items_widget.dart';
import 'package:stockscan/features/products/presentation/widgets/scanner_widget.dart';
import 'package:stockscan/features/products/presentation/widgets/total_amount.dart';

class SalesScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text(context.tr.sales)),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: MediaQuery.of(context).size.shortestSide * .05,
        children: [
          Expanded(child: ScannerWidget()),
          Expanded(flex: 2, child: ListSaleItemsWidget()),
          TotalAmount(),
        ],
      ),
    );
  }
}
