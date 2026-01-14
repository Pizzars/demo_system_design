import 'package:flutter/material.dart';
import 'package:verse_ds/design/atoms/atoms.dart';
import 'package:verse_ds/design/tokens/palette.dart';
import 'package:reactive_forms/reactive_forms.dart';

class FSwitch extends ReactiveFocusableFormField<bool, bool> {
  FSwitch({
    Key? key,
    String? formControlName,
    String? label,
  }) : super(
          key: key,
          formControlName: formControlName,
          builder: (field) {
            bool active = field.value ?? false;
            return Row(
              children: [
                GestureDetector(
                  onHorizontalDragUpdate: (_) =>
                      field.control.enabled ? field.didChange(!active) : null,
                  onTap: () =>
                      field.control.enabled ? field.didChange(!active) : null,
                  child: Stack(alignment: Alignment.center, children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        color: active ? Palette.primary : Palette.grey300,
                      ),
                      height: 20,
                      width: 31,
                      padding: const EdgeInsets.all(4),
                      margin: const EdgeInsets.symmetric(vertical: 4),
                    ),
                    AnimatedPositioned(
                        duration: const Duration(milliseconds: 250),
                        left: active ? 12 : 3,
                        child: Container(
                          width: 16,
                          height: 16,
                          decoration: const BoxDecoration(
                              shape: BoxShape.circle, color: Colors.white),
                          child: active
                              ? const Icon(Icons.check,
                                  size: 10, color: Palette.primary)
                              : const Icon(Icons.close,
                                  size: 10, color: Palette.grey300),
                        ))
                  ]),
                ),
                const CustomSpace.w8(),
                FText(label),
              ],
            );
          },
        );
}
