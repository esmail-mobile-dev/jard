import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stockscan/core/local_lang.dart';
import 'package:stockscan/core/utils.dart';
import 'package:stockscan/core/widget/alert.dart';
import 'package:stockscan/features/category/presentation/bloc/category_cubit.dart';
import 'package:stockscan/features/category/presentation/widgets/dialog_scan_Input.dart';
import 'package:stockscan/features/category/presentation/widgets/products_detail.dart';
import 'package:stockscan/features/products/presentation/bloc/products_cubit.dart';

class IventroryTable extends StatelessWidget {
  const new({super.key, required this.categoryState});
  final CategoryState categoryState;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductsCubit, ProductsState>(
      builder: (context, productsState) {
        return ListView.builder(
          itemCount: categoryState.categories.length,
          itemBuilder: (context, index) {
            final category = categoryState.categories[index];
            final producst = productsState.products
                .where((element) => element.categoryID == category.id)
                .toList();
            return Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      onPressed: () {
                        Utils.showButtomSheet(
                          context,
                          heightFactor: .95,

                          child: DialogScanInput(categoryEntity: category),
                        );
                      },
                      icon: Icon(Icons.qr_code),
                    ),
                    FittedBox(
                      child: Card(
                        elevation: 5,
                        child: Padding(
                          padding: EdgeInsets.all(
                            MediaQuery.of(context).size.shortestSide * .02,
                          ),
                          child: Text(category.name),
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        Utils.shoAlert(
                          context,
                          child: Alert(
                            message: context.tr.deleteMessage,
                            onPressed: () {
                              Utils.shoAlert(
                                context,
                                child: Alert(
                                  message: context.tr.deleteMessage,
                                  onPressed: () {
                                    context
                                        .read<CategoryCubit>()
                                        .deleteCategory(category);
                                    Navigator.of(context).pop();
                                  },
                                ),
                              );
                            },
                          ),
                        );
                      },
                      icon: Icon(Icons.delete),
                    ),
                  ],
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columnSpacing:
                        MediaQuery.of(context).size.shortestSide * .15,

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
                      DataColumn(label: Text(context.tr.carton)),
                      DataColumn(label: Text(context.tr.details)),
                    ],
                    rows: [
                      ...List.generate(producst.length, (indexProduct) {
                        final product = producst[indexProduct];
                        return DataRow(
                          cells: [
                            DataCell(
                              onTap: () {},
                              Text(
                                product.name,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMediumEmphasized,
                              ),
                            ),
                            DataCell(
                              Text(
                                product.quantity.toString(),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMediumEmphasized,
                              ),
                            ),
                            DataCell(
                              Text(
                                (product.quantity / product.picesPerCarton)
                                    .toStringAsFixed(2),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMediumEmphasized,
                              ),
                            ),
                            DataCell(
                              onTap: () {
                                Utils.showButtomSheet(
                                  heightFactor: .5,
                                  context,
                                  child: ProductsDetail(product: product),
                                );
                              },
                              Icon(
                                Icons.more_horiz,
                                color: Theme.of(context).colorScheme.secondary,
                              ),
                            ),
                          ],
                        );
                      }),
                    ],
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
