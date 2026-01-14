import 'package:flutter/material.dart';
import 'package:verse_ds/extensions/dimens_extension.dart';
import 'package:pin_code_fields/pin_code_fields.dart';


class FOtpInput extends StatefulWidget {
  
  final TextEditingController controller;

  
  final ValueChanged<String>? onChanged;

  
  final ValueChanged<String>? onCompleted;

  
  final bool inputEnabled;

  
  final bool errorOnCode;

  
  final VoidCallback? onTap;

  const FOtpInput({
    Key? key,
    required this.controller,
    this.onChanged,
    this.onCompleted,
    this.inputEnabled = true,
    this.errorOnCode = false,
    this.onTap,
  }) : super(key: key);

  @override
  State<FOtpInput> createState() => _FOtpInputState();
}

class _FOtpInputState extends State<FOtpInput> {
  bool get error => widget.errorOnCode;

  @override
  Widget build(BuildContext context) {
    const int length = 6;
    const double spacing = 8.0; 
    const double paddingFactor = 0.01; 

    return LayoutBuilder(
      builder: (context, constraints) {
        
        final double maxWidth = constraints.maxWidth;
        
        final double horizontalPad = maxWidth * paddingFactor;
        
        final double totalPad = horizontalPad * 2;
        
        final double totalGap = spacing * length;
        
        final double boxSize = (maxWidth - totalPad - totalGap) / length;

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPad),
          child: PinCodeTextField(
            appContext: context,
            length: length,
            controller: widget.controller,
            autoFocus: true,
            enabled: widget.inputEnabled,
            enableActiveFill: false,
            keyboardType: TextInputType.text,
            textInputAction: TextInputAction.done,
            cursorColor: Theme.of(context).primaryColor,
            animationType: AnimationType.fade,
            onTap: widget.onTap,
            onChanged: widget.onChanged,
            onCompleted: widget.onCompleted,
            hintCharacter: '0',
            hintStyle: TextStyle(
              fontSize: 16,
              color: Colors.grey.shade400,
            ),
            textStyle: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
            pinTheme: PinTheme(
              shape: PinCodeFieldShape.box,
              borderRadius: BorderRadius.circular(8),
              borderWidth: 1,
              fieldWidth: boxSize,
              fieldHeight: boxSize,
              fieldOuterPadding: EdgeInsets.symmetric(horizontal: spacing / 2),
              inactiveColor: Colors.grey.shade400,
              selectedColor: Theme.of(context).primaryColor,
              activeColor: Theme.of(context).primaryColor,
              inactiveFillColor: Colors.transparent,
              selectedFillColor: Colors.transparent,
              activeFillColor: Colors.transparent,
              errorBorderColor: Colors.redAccent,
            ),
          ),
        );
      },
    );
  }
}
