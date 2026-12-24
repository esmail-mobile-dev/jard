import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stockscan/core/local_lang.dart';
import 'package:stockscan/core/utils.dart';
import 'package:stockscan/core/widget/alert.dart';
import 'package:stockscan/core/widget/row_product.dart';
import 'package:stockscan/features/category/presentation/widgets/dialog_update_product.dart';
import 'package:stockscan/features/products/domain/entity/products.dart';
import 'package:stockscan/features/products/presentation/bloc/products_cubit.dart';

class ProductsDetail extends StatelessWidget {
  const new({super.key, required this.product});

  final Products product;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    Utils.showButtomSheet(
                      context,
                      child: DialogUpdateProduct(product: product),
                    );
                  },
                  icon: Icon(
                    Icons.edit,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ),
                Text(product.name),
                IconButton(
                  onPressed: () {
                    Utils.shoAlert(
                      context,
                      child: Alert(
                        message: context.tr.deleteMessage,
                        onPressed: () {
                          context.read<ProductsCubit>().deleteproducts(product);
                          Navigator.of(context).pop();
                          Navigator.of(context).pop();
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

            ProductRow(
              productName: '${context.tr.unit}:',
              productType: product.quantity.toString(),
            ),
            ProductRow(
              productName: '${context.tr.carton} :',
              productType: (product.quantity / product.picesPerCarton)
                  .toStringAsFixed(2),
            ),
            ProductRow(
              productName: '${context.tr.sellingPrice} :',
              productType: product.sellingPrice.toString(),
            ),
            ProductRow(
              productName: '${context.tr.purchasePrice} :',
              productType: product.purechasePrice.toString(),
            ),
            ProductRow(
              productName: '${context.tr.piecesPerCarton} :',
              productType: product.picesPerCarton.toString(),
            ),
          ],
        ),
      ),
    );
  }
}
