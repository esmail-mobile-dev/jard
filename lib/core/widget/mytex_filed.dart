import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

enum Validate { name, number }

class MytexFiled extends StatelessWidget {
  String? validatorPrice(String? p0) {
    if (p0 == null || p0.isEmpty) {
      return "Field is empty";
    }
    if (double.parse(p0.trim()) <= 0) {
      return "number is not valid";
    }

    return null;
  }

  String? validatorName(String? p0) {
    if (p0 == null || p0.isEmpty) {
      return "Field is empty";
    }

    return null;
  }

  const new({
    super.key,
    required this.lable,
    this.onChanged,
    this.keyboardType,
    required this.controller,
    required this.validate,
    this.widthFactor = 1,
  });
  final Function(String)? onChanged;
  final TextEditingController controller;
  final String lable;
  final double widthFactor;
  final TextInputType? keyboardType;
  final Validate validate;

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: widthFactor,
      child: ClipRRect(
        borderRadius: BorderRadiusGeometry.circular(10),
        child: TextFormField(
          inputFormatters: switch (validate) {
            Validate.name => [
              FilteringTextInputFormatter.allow(
                RegExp(r'[a-zA-Z\u0600-\u06FF\s]'),
              ),
            ],
            Validate.number => [FilteringTextInputFormatter.digitsOnly],
          },

          validator: switch (validate) {
            Validate.name => validatorName,
            Validate.number => validatorPrice,
          },

          keyboardType: keyboardType,
          onChanged: onChanged,
          controller: controller,
          decoration: InputDecoration(
            label: Text(lable, style: Theme.of(context).textTheme.bodyMedium),
            border: InputBorder.none,
            filled: true,
            fillColor: Theme.of(context).colorScheme.primaryContainer,
          ),
        ),
      ),
    );
  }
}
