import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stockscan/core/local_lang.dart';
import 'package:stockscan/core/widget/mytex_filed.dart';
import 'package:stockscan/features/products/domain/entity/products.dart';
import 'package:stockscan/features/products/presentation/bloc/products_cubit.dart';

class DialogUpdateProduct extends StatefulWidget {
  const new({super.key, required this.product});

  final Products product;

  @override
  State<DialogUpdateProduct> createState() => _DialogUpdateProductState();
}

class _DialogUpdateProductState extends State<DialogUpdateProduct> {
  TextEditingController nameController = TextEditingController();
  TextEditingController quantityController = TextEditingController();
  TextEditingController picesPerCartonController = TextEditingController();
  TextEditingController sellingPriceController = TextEditingController();
  TextEditingController purechasePriceController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey();
  late ProductUnit productUnit;
  @override
  void initState() {
    initController();
    super.initState();
  }

  @override
  void dispose() {
    nameController.dispose();
    quantityController.dispose();
    picesPerCartonController.dispose();
    sellingPriceController.dispose();
    purechasePriceController.dispose();
    super.dispose();
  }

  void initController() {
    productUnit = widget.product.productUnit;
    nameController.text = widget.product.name;
    quantityController.text = widget.product.quantity.toString();
    picesPerCartonController.text = widget.product.picesPerCarton.toString();
    sellingPriceController.text = widget.product.sellingPrice.toString();
    purechasePriceController.text = widget.product.purechasePrice.toString();

    if (productUnit == ProductUnit.carton &&
        widget.product.picesPerCarton > 0) {
      quantityController.text =
          (widget.product.quantity / widget.product.picesPerCarton).toString();
    }
  }

  void onChanged(ProductUnit? value) {
    if (value == null || value == productUnit) return;

    final quantity = double.tryParse(quantityController.text.trim());
    final pieces = double.tryParse(picesPerCartonController.text.trim());

    if (quantity != null && pieces != null && pieces > 0) {
      quantityController.text = value == ProductUnit.carton
          ? (quantity / pieces).toString()
          : (quantity * pieces).toString();
    }

    setState(() => productUnit = value);
  }

  void updateProduct() {
    if (!formKey.currentState!.validate()) {
      return;
    }
    final mainProduct = widget.product;
    final name = nameController.text.trim();
    final pieces = double.tryParse(picesPerCartonController.text.trim());
    var quantity = double.tryParse(quantityController.text.trim());
    final sellingPrice = double.tryParse(sellingPriceController.text.trim());
    final purechasePrice = double.tryParse(
      purechasePriceController.text.trim(),
    );
    if (pieces == null || quantity == null) {
      return;
    }

    if (productUnit == ProductUnit.carton) {
      quantity *= pieces;
    }

    final product = mainProduct.copyWith(
      name: name,
      quantity: quantity,
      picesPerCarton: pieces,
      productUnit: productUnit,
      sellingPrice: sellingPrice,
      purechasePrice: purechasePrice,
      updateAT: DateTime.now(),
    );
    context.read<ProductsCubit>().updateproducts(product);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: formKey,
        child: Column(
          spacing: MediaQuery.of(context).size.shortestSide * .06,
          children: [
            Text(context.tr.updateProduct),
            MytexFiled(
              controller: nameController,
              lable: context.tr.name,
              validate: Validate.name,
            ),
            MytexFiled(
              validate: Validate.number,
              controller: sellingPriceController,
              lable: context.tr.sellingPrice,
            ),
            MytexFiled(
              validate: Validate.number,
              controller: purechasePriceController,
              lable: context.tr.purchasePrice,
            ),
            Row(
              children: [
                Expanded(
                  child: MytexFiled(
                    validate: Validate.number,
                    controller: quantityController,
                    lable: context.tr.quantity,
                    keyboardType: TextInputType.number,
                  ),
                ),
                Expanded(
                  child: RadioGroup(
                    groupValue: productUnit,
                    onChanged: (value) {
                      onChanged(value);
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(context.tr.unit),
                        Radio<ProductUnit>(
                          value: ProductUnit.unit,
                          activeColor: Theme.of(context).colorScheme.secondary,
                        ),
                        Text(context.tr.carton),
                        Radio<ProductUnit>(
                          value: ProductUnit.carton,
                          activeColor: Theme.of(context).colorScheme.secondary,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            MytexFiled(
              keyboardType: TextInputType.number,
              controller: picesPerCartonController,
              lable: context.tr.piecesPerCarton,
              validate: Validate.number,
            ),

            ElevatedButton(
              onPressed: () {
                updateProduct();
              },
              child: Text(context.tr.done),
            ),
          ],
        ),
      ),
    );
  }
}
