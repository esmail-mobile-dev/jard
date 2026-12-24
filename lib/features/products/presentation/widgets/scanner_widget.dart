import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:stockscan/core/local_lang.dart';
import 'package:stockscan/core/utils.dart';
import 'package:stockscan/core/widget/over_lay_qr_code.dart';
import 'package:stockscan/features/products/domain/entity/products.dart';
import 'package:stockscan/features/products/presentation/bloc/products_cubit.dart';
import 'package:stockscan/features/products/presentation/widgets/dialog_saleItem.dart';
import 'package:stockscan/features/sale_item/presentation/bloc/sale_item_cubit.dart';

class ScannerWidget extends StatefulWidget {
  const new({super.key});

  @override
  State<ScannerWidget> createState() => _ScannerWidgetState();
}

class _ScannerWidgetState extends State<ScannerWidget> {
  late MobileScannerController controller;
  @override
  void initState() {
    controller = MobileScannerController(
      facing: CameraFacing.back,
      detectionSpeed: DetectionSpeed.noDuplicates,
      autoStart: false,
      autoZoom: true,
    );
    super.initState();
  }

  @override
  void dispose() {
    controller.stop();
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

    final isExistProduct = products.any(
      (element) => element.barcode == barcode,
    );
    if (!isExistProduct) {
      if (context.mounted) {
        Utils.shoSnackbar(context, content: context.tr.productNotFound);
        controller.stop();
      }

      return;
    }

    final product = products
        .where((element) => element.barcode == barcode)
        .firstOrNull;
    if (product == null) {
      return;
    }

    final saleitems = context.read<ListSaleItemes>().state;
    final isSaleItemExist = saleitems.any(
      (element) => element.productID == product.id,
    );
    if (isSaleItemExist) {
      if (context.mounted) {
        Utils.shoSnackbar(context, content: context.tr.productFound);
      }
      controller.stop();

      return;
    }

    controller.stop();
    Utils.showButtomSheet(context, child: DialogSaleItem(products: product));
  }

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: .8,
      child: GestureDetector(
        onTap: () {
          controller.start();
        },
        child: Card(
          child: BlocBuilder<ProductsCubit, ProductsState>(
            builder: (context, state) => MobileScanner(
              onDetect: (barcodes) {
                onDetect(barcodes, state.products);
              },
              errorBuilder: (p0, p1) => Icon(Icons.error),
              controller: controller,
              overlayBuilder: (context, constraints) =>
                  !controller.value.isRunning
                  ? Icon(Icons.qr_code)
                  : OverlayQrCode(
                      controller: controller,
                      constraints: constraints,
                    ),
              placeholderBuilder: (context) => Icon(Icons.qr_code),
            ),
          ),
        ),
      ),
    );
  }
}
