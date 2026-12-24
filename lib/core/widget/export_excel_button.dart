import 'package:material_ui/material_ui.dart';
import 'package:flutter_file_dialog/flutter_file_dialog.dart';
import 'package:stockscan/core/export_excel.dart';
import 'package:stockscan/core/local_lang.dart';
import 'package:stockscan/core/utils.dart';
import 'package:stockscan/core/widget/alert.dart';

class ExportExcelButton extends StatefulWidget {
  const ExportExcelButton({super.key});

  @override
  State<ExportExcelButton> createState() => _ExportExcelButtonState();
}

class _ExportExcelButtonState extends State<ExportExcelButton> {
  bool _loading = false;
  void confirm() {
    Utils.shoAlert(
      context,
      child: Alert(
        message: context.tr.saveExcelMessage,
        onPressed: () {
          Navigator.of(context).pop();
          _export();
        },
      ),
    );
  }

  Future<void> _export() async {
    setState(() => _loading = true);
    try {
      final file = await ExcelExportService.export();
      final savedPath = await FlutterFileDialog.saveFile(
        params: SaveFileDialogParams(sourceFilePath: file.path),
      );
      if (!mounted || savedPath == null) return;

      Utils.shoSnackbar(context, content: context.tr.saveExcelSuccess);
    } catch (e) {
      if (!mounted) return;
      Utils.shoSnackbar(context, content: context.tr.saveExcelError);
    } finally {
      if (mounted) {
        setState(() => _loading = false);
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: confirm,
      child: Row(
        children: [
          Expanded(child: Text(context.tr.exportFile)),
          _loading
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Expanded(child: const Icon(Icons.file_upload)),
        ],
      ),
    );
  }
}
