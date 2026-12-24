import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class OverlayQrCode extends StatelessWidget {
  const new({super.key, required this.controller, required this.constraints});

  final MobileScannerController controller;
  final BoxConstraints constraints;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border(
          left: BorderSide(
            color: Theme.of(context).colorScheme.tertiaryContainer,
          ),
          right: BorderSide(
            color: Theme.of(context).colorScheme.tertiaryContainer,
          ),
        ),
      ),

      child: Stack(
        alignment: AlignmentGeometry.topEnd,
        children: [
          IconButton(
            onPressed: () {
              controller.stop();
            },
            icon: Icon(Icons.stop_circle),
          ),
          Center(
            child: Divider(
              radius: BorderRadius.circular(constraints.maxWidth * .1),
              thickness: constraints.maxWidth * .005,
              endIndent: constraints.minWidth * .1,
              indent: constraints.minWidth * .1,

              color: Theme.of(context).colorScheme.tertiaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}
