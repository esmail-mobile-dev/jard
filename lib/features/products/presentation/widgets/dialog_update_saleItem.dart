import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stockscan/core/local_lang.dart';
import 'package:stockscan/core/utils.dart';
import 'package:stockscan/core/widget/alert.dart';
import 'package:stockscan/core/widget/mytex_filed.dart';
import 'package:stockscan/features/sale_item/domain/entity/sale_item.dart';
import 'package:stockscan/features/sale_item/presentation/bloc/sale_item_cubit.dart';
import 'package:stockscan/features/sales/presentation/bloc/sale_cubit.dart';

class DialogUpdateSaleItem extends StatefulWidget {
  const new({super.key, required this.saleItem});

  final SaleItem saleItem;

  @override
  State<DialogUpdateSaleItem> createState() => _DialogUpdateSaleItemState();
}

class _DialogUpdateSaleItemState extends State<DialogUpdateSaleItem> {
  TextEditingController quantityController = TextEditingController();
  TextEditingController unitPriceController = TextEditingController();
  TextEditingController subTotalController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey();
  @override
  void dispose() {
    quantityController.dispose();
    unitPriceController.dispose();
    subTotalController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    setController();
    super.initState();
  }

  void setController() {
    final saleItem = widget.saleItem;
    quantityController.text = saleItem.quantity.toString();
    unitPriceController.text = saleItem.unitPrice.toString();
    subTotalController.text = saleItem.subTotal.toString();
  }

  void onChange(String value) {
    final quantity = double.tryParse(quantityController.text.trim()) ?? 0;
    final unitPrice = double.tryParse(unitPriceController.text.trim()) ?? 0;
    subTotalController.text = (quantity * unitPrice).toString();
  }

  void deleteSaleItem() {
    context.read<ListSaleItemes>().deletSaleItem(widget.saleItem);
    final items = context.read<ListSaleItemes>().state;
    final total = items.fold<double>(0, (sum, item) => sum + item.subTotal);

    context.read<SaleTotal>().settTotal(total);
    Navigator.of(context).pop();
    Navigator.of(context).pop();
  }

  void updateSaleItem(BuildContext context) async {
    if (!formKey.currentState!.validate()) {
      return;
    }
    final saleItem = widget.saleItem.copyWith(
      quantity: double.parse(quantityController.text.trim()),
      unitPrice: double.parse(unitPriceController.text.trim()),
      subTotal: double.parse(subTotalController.text.trim()),
    );

    await context.read<ListSaleItemes>().updateSaleItem(saleItem);
    if (!context.mounted) {
      return;
    }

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
            Stack(
              alignment: AlignmentGeometry.centerEnd,
              children: [
                Center(child: Text(context.tr.updateItem)),
                IconButton(
                  onPressed: () {
                    Utils.shoAlert(
                      context,
                      child: Alert(
                        message: context.tr.deleteMessage,
                        onPressed: () {
                          deleteSaleItem();
                        },
                      ),
                    );
                  },
                  icon: Icon(
                    Icons.delete,
                    color: Theme.of(context).colorScheme.error,
                  ),
                ),
              ],
            ),
            Text(widget.saleItem.productName),
            MytexFiled(
              validate: Validate.number,
              lable: context.tr.quantity,
              controller: quantityController,
              keyboardType: TextInputType.number,
              onChanged: (p0) {
                onChange(p0);
              },
            ),
            MytexFiled(
              validate: Validate.number,
              lable: context.tr.unitPrice,
              controller: unitPriceController,
              keyboardType: TextInputType.number,
              onChanged: (p0) {
                onChange(p0);
              },
            ),
            MytexFiled(
              validate: Validate.number,
              lable: context.tr.subTotal,
              controller: subTotalController,
              keyboardType: TextInputType.number,
            ),
            ElevatedButton(
              onPressed: () async {
                updateSaleItem(context);
              },
              child: Text(context.tr.done),
            ),
          ],
        ),
      ),
    );
  }
}
