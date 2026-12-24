import 'package:material_ui/material_ui.dart';

abstract class Utils {
  static void shoAlert(BuildContext context, {required Widget child}) {
    showDialog(builder: (context) => child, context: context);
  }

  static void shoSnackbar(BuildContext context, {required String content}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        elevation: 5,
        backgroundColor: Theme.of(context).primaryColor,
        content: Text(content),
      ),
    );
  }

  static void showButtomSheet(
    BuildContext context, {
    double widthFactor = 1,
    Color? backgroundColor,
    double heightFactor = .8,
    required Widget child,
  }) {
    showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: backgroundColor ?? Theme.of(context).primaryColor,
      context: context,
      builder: (context) => FractionallySizedBox(
        widthFactor: widthFactor,
        heightFactor: heightFactor,
        child: SafeArea(
          child: DefaultTextStyle(
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              color: Theme.of(context).colorScheme.tertiaryContainer,
            ),
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                top: 10,
                left: 20,
                right: 20,
              ),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
