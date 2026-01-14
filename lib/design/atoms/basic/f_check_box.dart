import 'package:flutter/material.dart';
import 'package:verse_ds/design/atoms/atoms.dart';
import 'package:verse_ds/design/tokens/palette.dart';
import 'package:reactive_forms/reactive_forms.dart';

class FCheckBox extends ReactiveFocusableFormField<bool, bool> {
  FCheckBox({
    Key? key,
    String? formControlName,
    String? label,
  }) : super(
          key: key,
          formControlName: formControlName,
          builder: (field) {
            bool active = field.value ?? false;
            return GestureDetector(
              onTap: () =>
                  field.control.enabled ? field.didChange(!active) : null,
              child: Row(
                children: [
                  Container(
                    width: 16,
                    height: 16,
                    color: active ? Palette.primary : Palette.whiteAlpha200,
                  ),
                  const CustomSpace.w8(),
                  FText(label)
                ],
              ),
            );
          },
        );
}
