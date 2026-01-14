import 'package:flutter/material.dart';
import 'package:verse_ds/design/atoms/atoms.dart';
import 'package:verse_ds/design/tokens/tokens.dart';
import 'package:reactive_forms/reactive_forms.dart';



class FSelectionGroup extends StatelessWidget {
  final String? label;
  final List<SelectOption<String>> options;
  final String formControlName;
  final ComponentSize size;
  final bool showBorder;
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? borderColor;
  final Function(List<String>)? onSelectionChanged;
  final CrossAxisAlignment crossAxisAlignment;
  final MainAxisAlignment mainAxisAlignment;

  const FSelectionGroup({
    super.key,
    this.label,
    required this.options,
    required this.formControlName,
    this.size = ComponentSize.medium,
    this.showBorder = false,
    this.activeColor,
    this.inactiveColor,
    this.borderColor,
    this.onSelectionChanged,
    this.crossAxisAlignment = CrossAxisAlignment.start,
    this.mainAxisAlignment = MainAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    return ReactiveFormBuilder(
      form: () => FormGroup({
        formControlName: FormControl<List<String>>(value: []),
      }),
      builder: (context, form, child) {
        return Column(
          crossAxisAlignment: crossAxisAlignment,
          children: [
            
            if (label != null) ...[
              Text(
                label!,
                style: Styles.text(
                  fontSize: size.fontSize + 2,
                  fontWeight: FontWeight.w600,
                  height: 1,
                ),
              ),
              SizedBox(height: size.selectionItemSpacing),
            ],

            
            ReactiveFormField<List<String>, List<String>>(
              formControlName: formControlName,
              builder: (field) {
                final selectedValues = field.value ?? <String>[];

                return Column(
                  crossAxisAlignment: crossAxisAlignment,
                  children: options.map((option) {
                    final isSelected = selectedValues.contains(option.value);

                    return Padding(
                      padding:
                          EdgeInsets.only(bottom: size.selectionItemSpacing),
                      child: _buildOptionItem(
                        option: option,
                        isSelected: isSelected,
                        onChanged: (selected) {
                          List<String> newValues = List.from(selectedValues);
                          if (selected) {
                            newValues.add(option.value);
                          } else {
                            newValues.remove(option.value);
                          }
                          field.didChange(newValues);
                          onSelectionChanged?.call(newValues);
                        },
                        enabled: option.enabled,
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildOptionItem({
    required SelectOption<String> option,
    required bool isSelected,
    required Function(bool) onChanged,
    required bool enabled,
  }) {
    return GestureDetector(
      onTap: enabled ? () => onChanged(!isSelected) : null,
      child: Container(
        padding: size.selectionItemPadding,
        decoration: showBorder
            ? BoxDecoration(
                border: Border.all(
                  color: isSelected
                      ? (activeColor ?? Palette.primary)
                      : (borderColor ?? Palette.grey300),
                  width: isSelected ? 2 : 1,
                ),
                borderRadius: BorderRadius.circular(size.borderRadius),
                color: isSelected
                    ? (activeColor ?? Palette.primary).withOpacity(0.1)
                    : Colors.transparent,
              )
            : null,
        child: Row(
          mainAxisAlignment: mainAxisAlignment,
          children: [
            
            Container(
              width: size.checkboxSize,
              height: size.checkboxSize,
              decoration: BoxDecoration(
                color: isSelected
                    ? (activeColor ?? Palette.primary)
                    : (inactiveColor ?? Palette.whiteAlpha200),
                borderRadius: BorderRadius.circular(2),
                border: Border.all(
                  color: isSelected
                      ? (activeColor ?? Palette.primary)
                      : (borderColor ?? Palette.grey300),
                  width: 1,
                ),
              ),
              child: isSelected
                  ? Icon(
                      Icons.check,
                      size: size.checkboxSize * 0.7,
                      color: Colors.white,
                    )
                  : null,
            ),

            SizedBox(width: size.selectionItemSpacing),

            
            if (option.icon != null) ...[
              Icon(
                option.icon,
                size: size.iconSize,
                color: enabled
                    ? (option.iconColor ??
                        (isSelected
                            ? activeColor ?? Palette.primary
                            : Palette.grey600))
                    : Palette.grey400,
              ),
              SizedBox(width: size.selectionItemSpacing),
            ],

            
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FText(
                    option.label,
                    fontSize: size.fontSize,
                    textColor: enabled
                        ? (isSelected ? activeColor ?? Palette.primary : null)
                        : Palette.grey400,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  ),
                  if (option.description != null) ...[
                    SizedBox(height: 2),
                    FText(
                      option.description!,
                      fontSize: size.fontSize - 2,
                      textColor: enabled ? Palette.grey600 : Palette.grey400,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
