class AppRegex {
  AppRegex._();

  static final RegExp _emailRegex = RegExp(
    r"^(?!.*\.\.)[A-Za-z0-9!#$%&'*+/=?^_`{|}~-]+"
    r"(?:\.[A-Za-z0-9!#$%&'*+/=?^_`{|}~-]+)*@"
    r"[A-Za-z0-9](?:[A-Za-z0-9-]{0,61}[A-Za-z0-9])?"
    r"(?:\.[A-Za-z0-9](?:[A-Za-z0-9-]{0,61}[A-Za-z0-9])?)+$",
  );

  static final RegExp _uppercaseRegex = RegExp(r'[A-Z]');
  static final RegExp _lowercaseRegex = RegExp(r'[a-z]');
  static final RegExp _numberRegex = RegExp(r'\d');
  static final RegExp _specialCharacterRegex = RegExp(r'[^A-Za-z0-9\s]');

  static bool isEmailValid(String email) => _emailRegex.hasMatch(email);

  static bool isPasswordValid(String password, {int minLength = 8}) {
    return hasMinLength(password, minLength: minLength) &&
        hasUpperCase(password) &&
        hasLowerCase(password) &&
        hasNumber(password) &&
        hasSpecialCharacter(password);
  }

  /// Individual password checks — useful for real-time UI requirement indicators.
  static bool hasMinLength(String value, {int minLength = 8}) =>
      value.length >= minLength;

  static bool hasUpperCase(String value) => _uppercaseRegex.hasMatch(value);

  static bool hasLowerCase(String value) => _lowercaseRegex.hasMatch(value);

  static bool hasNumber(String value) => _numberRegex.hasMatch(value);

  static bool hasSpecialCharacter(String value) =>
      _specialCharacterRegex.hasMatch(value);
}
