import 'package:flutter/material.dart';
import 'package:verse_ds/design/atoms/atoms.dart';
import 'package:verse_ds/design/tokens/tokens.dart';
import 'package:reactive_forms/reactive_forms.dart';

class FRadio<T> extends ReactiveFocusableFormField<T, T> {
  FRadio({
    Key? key,
    String? formControlName,
    SelectOption<T>? data,
    ReactiveFormFieldCallback<T>? onChanged,
  }) : super(
          key: key,
          formControlName: formControlName,
          builder: (field) {
            bool active = field.value == data?.value;
            return GestureDetector(
              
              
              onTap: () {
                field.didChange(data?.value);
                onChanged?.call(field.control);
              },
              child: Row(
                children: [
                  Container(
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      border: Border.all(
                        width: 2,
                        color: active ? Palette.primary : Palette.grey300,
                      ),
                    ),
                    child: Center(
                      child: Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color:
                              active ? Palette.primary : Palette.whiteAlpha900,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  FText(data?.label)
                ],
              ),
            );
          },
        );
}
