import 'package:material_ui/material_ui.dart';

class ProductRow extends StatelessWidget {
  const new({super.key, required this.productName, required this.productType});

  final String productName;
  final String productType;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.tertiaryContainer,
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,

          children: [
            Expanded(flex: 2, child: Text(productName)),
            Expanded(child: Center(child: Text(productType))),
          ],
        ),
      ),
    );
  }
}
