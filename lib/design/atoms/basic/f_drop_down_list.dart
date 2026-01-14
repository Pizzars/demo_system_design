

import 'package:flutter/material.dart';
import 'package:verse_ds/design/atoms/atoms.dart';
import 'package:verse_ds/design/tokens/tokens.dart';
import 'package:verse_ds/extensions/form_validation_messages_extension.dart';
import 'package:reactive_forms/reactive_forms.dart';

class FDropDownList extends StatelessWidget {
  final String label;
  final String? hint;
  final List<SelectOption<String>> options;
  final String? formControlName;

  const FDropDownList({
    super.key,
    required this.label,
    required this.options,
    this.formControlName,
    this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FText(label, fontWeight: FontWeight.w600),
        const CustomSpace.h8(),
        ReactiveDropdownField<String>(
          formControlName: formControlName,
          hint: FText(hint),
          validationMessages: context.validationMessages,
          items: List.generate(
            options.length,
            (index) => DropdownMenuItem(
              value: options[index].value,
              child: Text(options[index].label),
            ),
          ),
          decoration: Decorators.inputDecoration(
            enabled: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16),
          ),
          icon: const RotatedBox(
            quarterTurns: 1,
            child: Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
            ),
          ),
        ),
      ],
    );
  }
}
