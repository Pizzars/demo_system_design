import 'package:flutter/material.dart';
import 'package:verse_ds/design/organisms/calendar/custom_date_picker.dart';
import 'package:verse_ds/design/tokens/tokens.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../atoms.dart';

class FDateFormField<T> extends ReactiveFormField<T, DateTime> {
  FDateFormField({
    Key? key,
    required this.label,
    String? formControlName,
    Map<String, String Function(Object)>? validationMessages,
    this.prefixIconPath = '',
    this.enabled = true,
    this.inputValueType = InputValueType.text,
    this.matchValue,
    this.hintText,
  }) : super(
          key: key,
          formControlName: formControlName,
          validationMessages: validationMessages,
          builder: (ReactiveFormFieldState<T, DateTime> field) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FText(label, fontWeight: FontWeight.w600),
                const CustomSpace.h8(),
                SizedBox(
                  child: ReactiveTextField(
                    onTap: (object) => _onTap(field),
                    formControlName: formControlName,
                    validationMessages: validationMessages,
                    style: Styles.text(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      height: 1,
                    ),
                    cursorHeight: 16,
                    cursorColor: Palette.primary,
                    inputFormatters: const [],
                    readOnly: true,
                    decoration: Decorators.inputDecoration(
                      enabled: enabled!,
                      suffixIcon: field.control.value == null
                          ? IconButton(
                              onPressed: () => _onTap(field),
                              icon: const Icon(Icons.calendar_today),
                            )
                          : IconButton(
                              onPressed: () => field.control.value = null,
                              icon: const Icon(Icons.close),
                            ),
                    ),
                  ),
                ),
              ],
            );
          },
        );

  static void _onTap<T>(ReactiveFormFieldState<T, DateTime> field) {
    showDatePicker(
      context: field.context,
      initialDate: kToday,
      firstDate: kFirstDay,
      lastDate: kLastDay,
    ).then((value) {
      if (value != null) {
        field.didChange(value);
      }
    });
  }

  
  final String? label;

  
  final bool? enabled;

  
  final InputValueType? inputValueType;

  
  final String? matchValue;

  
  final String? hintText;

  
  final String? prefixIconPath;
}
