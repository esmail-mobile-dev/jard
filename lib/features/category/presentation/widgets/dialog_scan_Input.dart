import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:stockscan/core/local_lang.dart';
import 'package:stockscan/core/utils.dart';
import 'package:stockscan/core/widget/mytex_filed.dart';
import 'package:stockscan/core/widget/over_lay_qr_code.dart';
import 'package:stockscan/features/category/domain/entity/category_entity.dart';
import 'package:stockscan/features/products/domain/entity/products.dart';
import 'package:stockscan/features/products/presentation/bloc/products_cubit.dart';

class DialogScanInput extends StatefulWidget {
  const new({super.key, required this.categoryEntity});
  final CategoryEntity categoryEntity;

  @override
  State<DialogScanInput> createState() => _DialogScanInputState();
}

class _DialogScanInputState extends State<DialogScanInput> {
  TextEditingController nameController = TextEditingController();
  TextEditingController quantityController = TextEditingController();
  TextEditingController picesPerCartonController = TextEditingController();
  TextEditingController sellingPriceController = TextEditingController();
  TextEditingController purechasePriceController = TextEditingController();
  MobileScannerController controller = MobileScannerController(
    autoStart: false,
    facing: CameraFacing.back,
    detectionSpeed: DetectionSpeed.noDuplicates,
    autoZoom: true,
  );
  bool isDetect = false;
  ProductUnit productUnit = ProductUnit.unit;
  String initBarcode = '';
  final GlobalKey<FormState> formKey = GlobalKey();
  @override
  void dispose() {
    nameController.dispose();
    quantityController.dispose();
    picesPerCartonController.dispose();
    sellingPriceController.dispose();
    purechasePriceController.dispose();
    controller.dispose();
    super.dispose();
  }

  void onDetect(BarcodeCapture barcodes, List<Products> products) {
    if (barcodes.barcodes.isEmpty) {
      return;
    }
    final barcode = barcodes.barcodes.first.rawValue;
    if (barcode == null) {
      return;
    }
    products;
    if (products.any((element) => element.barcode == barcode)) {
      Navigator.of(context).pop();
      if (context.mounted) {
        Utils.shoSnackbar(context, content: context.tr.productFound);
      }
      return;
    }

    initBarcode = barcode;
    controller.stop();
    isDetect = true;

    setState(() {});
  }

  Future<void> createProduct(BuildContext context) async {
    if (!formKey.currentState!.validate()) {
      return;
    }
    double quantity = double.parse(quantityController.text.trim());
    if (productUnit == ProductUnit.carton) {
      quantity =
          double.parse(quantityController.text.trim()) *
          double.parse(picesPerCartonController.text.trim());
    }
    final product = Products(
      id: '',
      categoryID: widget.categoryEntity.id,
      name: nameController.text.trim(),
      barcode: initBarcode,
      purechasePrice: double.parse(purechasePriceController.text.trim()),
      sellingPrice: double.parse(sellingPriceController.text.trim()),
      quantity: quantity,
      picesPerCarton: double.parse(picesPerCartonController.text.trim()),
      creatAt: DateTime.now(),
      updateAT: DateTime.now(),
      productUnit: productUnit,
    );
    await context.read<ProductsCubit>().addproducts(product);

    if (context.mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: formKey,
        child: Column(
          spacing: MediaQuery.of(context).size.shortestSide * .05,
          children: [
            Stack(
              alignment: AlignmentGeometry.center,
              children: [
                Text(widget.categoryEntity.name),
                Align(
                  alignment: AlignmentGeometry.topEnd,
                  child: IconButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    icon: Icon(
                      Icons.clear,
                      color: Theme.of(context).colorScheme.primaryContainer,
                    ),
                  ),
                ),
              ],
            ),
            GestureDetector(
              onTap: () {
                controller.start();
              },
              child: SizedBox(
                height: MediaQuery.of(context).size.width * .5,
                width: MediaQuery.of(context).size.width * .8,
                child: Card(
                  elevation: 5,
                  child: BlocBuilder<ProductsCubit, ProductsState>(
                    builder: (context, state) => MobileScanner(
                      errorBuilder: (p0, p1) => Icon(Icons.error),
                      overlayBuilder: (context, constraints) =>
                          !controller.value.isRunning
                          ? Icon(Icons.qr_code)
                          : OverlayQrCode(
                              controller: controller,
                              constraints: constraints,
                            ),

                      placeholderBuilder: (context) => Icon(Icons.qr_code),
                      onDetect: (barcodes) async {
                        onDetect(barcodes, state.products);
                      },

                      controller: controller,
                    ),
                  ),
                ),
              ),
            ),

            if (isDetect) ...[
              MytexFiled(
                validate: Validate.name,
                controller: nameController,
                lable: context.tr.productName,
              ),
              MytexFiled(
                validate: Validate.number,
                keyboardType: TextInputType.number,
                controller: sellingPriceController,
                lable: context.tr.sellingPrice,
              ),
              MytexFiled(
                validate: Validate.number,
                controller: purechasePriceController,
                lable: context.tr.purchasePrice,
                keyboardType: TextInputType.number,
              ),
              Row(
                children: [
                  Expanded(
                    child: MytexFiled(
                      controller: quantityController,
                      lable: context.tr.quantity,
                      keyboardType: TextInputType.number,
                      validate: Validate.number,
                    ),
                  ),
                  Expanded(
                    child: RadioGroup(
                      groupValue: productUnit,
                      onChanged: (value) {
                        if (value != null) {
                          productUnit = value;
                          setState(() {});
                        }
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(context.tr.unit),
                          Radio<ProductUnit>(
                            value: ProductUnit.unit,
                            activeColor: Theme.of(context)
                                .colorScheme
                                .secondary,
                          ),
                          Text(context.tr.carton),
                          Radio<ProductUnit>(
                            value: ProductUnit.carton,
                            activeColor: Theme.of(context)
                                .colorScheme
                                .secondary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              MytexFiled(
                validate: Validate.number,
                keyboardType: TextInputType.number,
                controller: picesPerCartonController,
                lable: context.tr.piecesPerCarton,
              ),

              Row(
                children: [
                  Text('${context.tr.barcode} :'),
                  Expanded(child: Center(child: Text(initBarcode))),
                ],
              ),
              ElevatedButton(
                onPressed: () async {
                  await createProduct(context);
                },
                child: Text(context.tr.done),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
