import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

class CustomSelectableItem<T> extends ReactiveFocusableFormField<T, T> {
  CustomSelectableItem({
    Key? key,
    required Widget child,
    T? value,
    String? formControlName,
  }) : super(
          key: key,
          formControlName: formControlName,
          builder: (field) {
            return GestureDetector(
              onTap: () => field.didChange(value),
              child: child,
            );
          },
        );
}
