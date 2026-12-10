import 'app_regex.dart';

class Validators {
  Validators._();

  static String? validateRequired(
    String? value, {
    String fieldName = 'This field',
  }) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    final requiredError = validateRequired(value, fieldName: 'Email');
    if (requiredError != null) return requiredError;

    if (!AppRegex.isEmailValid(value!.trim())) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  /// Validates password step-by-step and returns the exact missing requirement.
  /// Rules checked in order:
  /// 1. Not empty
  /// 2. Minimum length (default: 8)
  /// 3. At least 1 uppercase letter (`A-Z`)
  /// 4. At least 1 lowercase letter (`a-z`)
  /// 5. At least 1 number (`0-9`)
  /// 6. At least 1 special character (e.g., `@`, `#`, `$`)

  static String? validatePassword(String? value, {int minLength = 8}) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (!AppRegex.hasMinLength(value, minLength: minLength)) {
      return 'Password must be at least $minLength characters';
    }
    if (!AppRegex.hasUpperCase(value)) {
      return 'Password must contain at least one uppercase letter';
    }
    if (!AppRegex.hasLowerCase(value)) {
      return 'Password must contain at least one lowercase letter';
    }
    if (!AppRegex.hasNumber(value)) {
      return 'Password must contain at least one number';
    }
    if (!AppRegex.hasSpecialCharacter(value)) {
      return 'Password must contain at least one special character';
    }
    return null;
  }

  /// Validates that [value] is not empty and matches [password] exactly.
  ///
  /// Usage: Confirm Password field in Sign Up / Reset Password forms.
  /// ```dart
  /// validator: (val) => Validators.validateConfirmPassword(
  ///   val,
  ///   password: _passwordController.text,
  /// ),
  /// ```
  static String? validateConfirmPassword(
    String? value, {
    required String password,
  }) {
    if (value == null || value.isEmpty) {
      return 'Confirm password is required';
    }
    if (value != password) {
      return 'Passwords do not match';
    }
    return null;
  }
}
