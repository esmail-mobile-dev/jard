import 'package:material_ui/material_ui.dart';
import 'package:stockscan/core/local_lang.dart';

class Alert extends StatelessWidget {
  const new({super.key, required this.message, required this.onPressed});
  final String message;
  final void Function() onPressed;
  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: .8,
      heightFactor: .3,
      child: Card(
        elevation: 5,
        color: Theme.of(context).colorScheme.primaryContainer,
        child: Stack(
          alignment: AlignmentGeometry.bottomCenter,
          children: [
            Center(child: Text(message, textAlign: TextAlign.center)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(onPressed: onPressed, child: Text(context.tr.done)),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text(context.tr.cancel),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
