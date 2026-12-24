import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stockscan/core/local_lang.dart';
import 'package:stockscan/core/widget/mytex_filed.dart';
import 'package:stockscan/features/category/domain/entity/category_entity.dart';
import 'package:stockscan/features/category/presentation/bloc/category_cubit.dart';

class CategoryDialog extends StatefulWidget {
  const new({super.key});

  @override
  State<CategoryDialog> createState() => _CategoryDialogState();
}

class _CategoryDialogState extends State<CategoryDialog> {
  final TextEditingController controller = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey();
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void createCategory() {
    if (!formKey.currentState!.validate()) {
      return;
    }
    final CategoryEntity categoryEntity = CategoryEntity(
      id: '',
      name: controller.text.trim(),
      creatAt: DateTime.now(),
    );
    context.read<CategoryCubit>().addCategory(categoryEntity);
    controller.clear();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: MediaQuery.of(context).size.shortestSide * .05,
        children: [
          Text(context.tr.createCategory),
          MytexFiled(
            controller: controller,
            lable: context.tr.categoryName,
            validate: Validate.name,
          ),
          ElevatedButton(
            onPressed: () {
              createCategory();
            },

            child: Text(context.tr.add),
          ),
        ],
      ),
    );
  }
}
