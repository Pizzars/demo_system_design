import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

extension FormValidationMessagesExtension on BuildContext {
  Map<String, String Function(Object)> get validationMessages {
    return {
      ValidationMessage.required: (_) => "This field is required",
      ValidationMessage.email: (_) => "Enter a valid email",
      ValidationMessage.minLength: (x) =>
          "Enter at least ${(x as Map<String, dynamic>)['requiredLength'] as int} characters",
      ValidationMessage.maxLength: (x) =>
          "Enter at most ${(x as Map<String, dynamic>)['requiredLength'] as int} characters",
      ValidationMessage.number: (_) => "Enter a valid number",
      ValidationMessage.mustMatch: (_) =>
          "The passwords do not match, check both and try again",
      'atLeastOneUpperCase': (_) => "Must have at least one uppercase letter",
      'atLeastOneNumber': (_) => "Must have at least one number",
    };
  }
}
