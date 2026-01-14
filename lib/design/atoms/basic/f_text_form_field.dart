import 'package:flutter/material.dart';
import 'package:verse_ds/design/tokens/tokens.dart';
import 'package:verse_ds/extensions/form_validation_messages_extension.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../atoms.dart';

class FTextFormField extends StatefulWidget {
  const FTextFormField({
    super.key,
    required this.label,
    required this.formControlName,
    this.enabled = true,
    this.inputValueType = InputValueType.text,
    this.matchValue,
    this.hintText,
    this.prefixIconPath,
    this.suffixIconPath,
    this.validationMessages,
    this.size = ComponentSize.large,
  });

  
  final String? label;

  final String? formControlName;

  
  final bool? enabled;

  
  final InputValueType? inputValueType;

  
  final String? matchValue;

  
  final String? hintText;

  
  final String? prefixIconPath;

  
  final String? suffixIconPath;

  
  final Map<String, String Function(Object)>? validationMessages;

  
  final ComponentSize size;

  @override
  FTextFormFieldState createState() => FTextFormFieldState();
}

class FTextFormFieldState extends State<FTextFormField> {
  bool obscureText = false;

  @override
  void initState() {
    super.initState();
    
    obscureText = (widget.inputValueType == InputValueType.password);
  }

  @override
  Widget build(BuildContext context) {
    
    
    
    
    
    
    
    
    
    
    
    
    try {
      
      final form = ReactiveForm.of(context);
      final formGroup = form is FormGroup ? form : null;
      final controlName = widget.formControlName;
      if (controlName == null ||
          formGroup == null ||
          !formGroup.controls.containsKey(controlName)) {
        return const Text(
          'Error: El campo de formulario no está disponible.',
          style: TextStyle(color: Colors.red),
        );
      }

      final control = formGroup.control(controlName);
      
      if (control.value == null) {
        control.value = '';
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label ?? '',
            style: Styles.text(
                fontSize: widget.size.fontSize,
                fontWeight: FontWeight.w600,
                height: 1),
          ),
          const CustomSpace.h4(),
          ReactiveTextField<String>(
            readOnly: !(widget.enabled ?? true),
            formControlName: controlName,
            validationMessages:
                widget.validationMessages ?? context.validationMessages,
            showErrors: (control) => control.invalid && control.touched,
            textInputAction: TextInputAction.next,
            style: Styles.text(
                fontSize: widget.size.fontSize,
                fontWeight: FontWeight.w400,
                height: 1),
            keyboardType: _keyboardType(),
            obscureText: obscureText,
            cursorHeight: widget.size.cursorHeight,
            cursorColor: Palette.primary,
            inputFormatters: const [],
            decoration: Decorators.inputDecoration(
              enabled: widget.enabled ?? true,
              suffixIcon: sufixIcon(),
              contentPadding: EdgeInsets.all(widget.size.contentPadding),
              size: widget.size,
            ),
          ),
        ],
      );
    } catch (e, stack) {
      
      
      
      
      
      
      
      
      
      
      
      
      
      
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label ?? '',
            style: Styles.text(
                fontSize: widget.size.fontSize,
                fontWeight: FontWeight.w600,
                height: 1),
          ),
          const CustomSpace.h4(),
          const Text(
            'Error inesperado en el campo de formulario.',
            style: TextStyle(color: Colors.red, fontSize: 12),
          ),
        ],
      );
    }
  }

  void _defineObscureTextValue() {
    setState(() {
      obscureText = (widget.inputValueType == InputValueType.password);
    });
  }

  TextInputType _keyboardType() {
    switch (widget.inputValueType!) {
      case InputValueType.email:
        return TextInputType.emailAddress;
      case InputValueType.password:
        return TextInputType.visiblePassword;
      case InputValueType.phone:
      case InputValueType.number:
        return TextInputType.number;
      case InputValueType.text:
        return TextInputType.text;
    }
  }

  Widget? sufixIcon() {
    if (widget.inputValueType == InputValueType.password) {
      return GestureDetector(
        onTap: () => setState(() => obscureText = !obscureText),
        child: SizedBox.square(
          dimension: widget.size.iconSize,
          child: Center(
              child: Icon(
            obscureText ? Icons.visibility_off : Icons.visibility,
            color: Palette.grey400,
            size: widget.size.iconSize,
          )),
        ),
      );
    }
    if (widget.suffixIconPath != null) {
      return SizedBox.square(
        dimension: widget.size.iconSize,
        child: Center(
          child: FIcon(
            widget.suffixIconPath!,
            color: Palette.grey400,
            width: widget.size.iconSize,
            height: widget.size.iconSize,
          ),
        ),
      );
    }
    return null;
  }
}

enum InputValueType {
  text,
  number,
  phone,
  email,
  password,
}
