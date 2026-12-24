import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stockscan/core/local_lang.dart';
import 'package:stockscan/core/widget/mytex_filed.dart';
import 'package:stockscan/features/products/domain/entity/products.dart';
import 'package:stockscan/features/sale_item/domain/entity/sale_item.dart';
import 'package:stockscan/features/sale_item/presentation/bloc/sale_item_cubit.dart';
import 'package:stockscan/features/sales/presentation/bloc/sale_cubit.dart';
import 'package:uuid/uuid.dart';

class DialogSaleItem extends StatefulWidget {
  const new({super.key, required this.products});
  final Products products;
  @override
  State<DialogSaleItem> createState() => _DialogSaleItemState();
}

class _DialogSaleItemState extends State<DialogSaleItem> {
  TextEditingController quantityController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey();
  @override
  void dispose() {
    quantityController.dispose();
    super.dispose();
  }

  void creatSalitem() {
    if (!formKey.currentState!.validate()) {
      return;
    }
    final products = widget.products;
    String id = Uuid().v4();

    final double quantity = quantityController.text.trim().isEmpty
        ? 0
        : double.parse(quantityController.text.trim());

    final saleItem = SaleItem(
      id: id,
      saleID: '',
      productID: products.id,
      productName: products.name,
      quantity: quantity,
      unitPrice: products.sellingPrice,
      subTotal: quantity * products.sellingPrice,
    );
    context.read<ListSaleItemes>().addSaleItem(saleItem);
    final items = context.read<ListSaleItemes>().state;
    final total = items.fold<double>(0, (sum, item) => sum + item.subTotal);
    context.read<SaleTotal>().settTotal(total);

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: formKey,
        child: Column(
          spacing: MediaQuery.of(context).size.shortestSide * .05,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(context.tr.updateItem),
            Row(
              spacing: MediaQuery.of(context).size.shortestSide * .05,
              children: [
                Text("${context.tr.productName} :"),
                Text(widget.products.name),
              ],
            ),
            MytexFiled(
              lable: context.tr.quantity,
              controller: quantityController,
              keyboardType: TextInputType.number,
              validate: Validate.number,
            ),

            ElevatedButton(
              onPressed: () {
                creatSalitem();
              },
              child: Text(context.tr.done),
            ),
          ],
        ),
      ),
    );
  }
}
