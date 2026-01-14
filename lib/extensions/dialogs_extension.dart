import 'package:flutter/material.dart';
import 'package:verse_ds/design/organisms/dialogs/loading_dialog.dart';
import 'package:verse_ds/design/organisms/dialogs/message_dialog.dart';
























extension DialogsExtension on BuildContext {
  
  
  
  
  
  
  
  
  
  
  
  Future<void> showMessageDialog({
    String? title,
    String? message,
  }) async {
    showDialog(
      context: this,
      builder: (_) => MessageDialog(title: title, message: message),
    );
  }

  
  
  
  
  
  
  
  
  
  
  Future<void> showLoadingDialog() async {
    showDialog(
      context: this,
      barrierDismissible: false,
      builder: (_) => const LoadingDialog(),
    );
  }

  
  
  
  
  
  
  void hideLoadingDialog() => Navigator.pop(this);

  
  
  
  
  
  
  
  
  
  
  
  
  
  
  Future<void> showDynamicDialog({
    required bool dimisible,
    required Widget child,
  }) async {
    showDialog(
        context: this,
        barrierDismissible: dimisible,
        barrierColor: Colors.transparent,
        builder: (context) {
          return Material(color: Colors.transparent, child: child);
        });
  }
}
