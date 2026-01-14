import 'package:verse_ds/design/atoms/basic/f_text_form_field.dart';
import 'package:reactive_forms/reactive_forms.dart';

FormControl<T> reactiveFormControl<T>({
  InputValueType? valueType,
  bool isRequired = true,
  List<Validator<dynamic>> extraValidators = const [],
}) {
  return FormControl<T>(
    validators: [
      if (isRequired) Validators.required,
      if (valueType == InputValueType.email) Validators.email,
      if (valueType == InputValueType.password) ...[
        Validators.minLength(8),
        const AtLeastOneUpperCaseValidator(),
        const AtLeastOneNumberValidator(),
      ],
      ...extraValidators,
    ],
  );
}

class AtLeastOneUpperCaseValidator extends Validator<String> {
  const AtLeastOneUpperCaseValidator() : super();

  @override
  Map<String, dynamic>? validate(AbstractControl<String> control) {
    final value = control.value;

    if (value == null || value.isEmpty) {
      return {'atLeastOneUpperCase': true};
    }

    
    if (!value.contains(RegExp('[A-Z]'))) {
      return {'atLeastOneUpperCase': true};
    }

    return null;
  }
}

class AtLeastOneNumberValidator extends Validator<String> {
  const AtLeastOneNumberValidator() : super();

  @override
  Map<String, dynamic>? validate(AbstractControl<String> control) {
    final value = control.value;

    if (value == null || value.isEmpty) {
      return {'atLeastOneNumber': true};
    }

    
    if (!value.contains(RegExp('[0-9]'))) {
      return {'atLeastOneNumber': true};
    }

    return null;
  }
}

class MustMatchPasswordsValidator extends Validator<String> {
  const MustMatchPasswordsValidator(
    this.controlName,
    this.matchingControlName,
  ) : super();
  final String controlName;
  final String matchingControlName;

  @override
  Map<String, dynamic>? validate(AbstractControl<dynamic> control) {
    final error = {ValidationMessage.mustMatch: true};

    if (control is! FormGroup) {
      return error;
    }

    final formControl = control.control(controlName);
    final matchingFormControl = control.control(matchingControlName);

    if (formControl.pristine) {
      return null;
    }

    if (formControl.value != matchingFormControl.value) {
      matchingFormControl
        ..setErrors(error)
        ..markAsTouched();
    } else {
      matchingFormControl.removeError(ValidationMessage.mustMatch);
    }

    return null;
  }
}
