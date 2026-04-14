import 'dart:io';

class AppValidator {
  static final RegExp nameExp = RegExp(r'^\w+$');
  static final RegExp validCharacters = RegExp(r'^[a-zA-Z\s]+$');

  static String? Function(String?) validateOTP({String? error}) =>
      (String? value) {
        if (value == null || value.isEmpty || value.trim().isEmpty) {
          return error ?? 'OTP field is required.';
        }
        if (value.length < 4) return 'Invalid Code';
        return null;
      };

  static String? Function(String?) validateAlphaNumeric({String? error}) =>
      (String? value) {
        if (value!.isEmpty) return error ?? 'Field is required.';
        if (!nameExp.hasMatch(value)) {
          return error ?? 'Please enter only alphanumeric characters.';
        }
        return null;
      };

  static String? Function(String?) validateUsername({String? error}) =>
      (String? value) {
        if (value!.isEmpty) {
          return error ?? 'Please a valid username is required';
        }
        if (!nameExp.hasMatch(value)) {
          return error ?? 'Please enter only alphanumeric characters.';
        }
        return null;
      };

  static String? Function(String?) validateAlpha({String? error}) =>
      (String? value) {
        if (value!.isEmpty) return error ?? 'Name is required.';
        final RegExp alphaExp = RegExp(r'^[A-Za-z ]+$');
        if (!alphaExp.hasMatch(value)) {
          return error ?? 'Please enter only alphabetical characters.';
        }
        return null;
      };

  static String? Function(String?) validateDouble({String? error}) =>
      (String? value) {
        if (value == null || value.isEmpty) {
          return error ?? 'Field is required.';
        }
        if ((double.tryParse(value) ?? 0.0) <= 0.0) {
          return error ?? 'Not a valid number.';
        }
        return null;
      };

  static String? Function(String?) validateInt(
          {String? error, bool dependsOnTopValue = false, int? min}) =>
      (String? value) {
        if (dependsOnTopValue) return error ?? 'Top field is required';
        if (value == null || value.isEmpty) {
          return error ?? 'Field is required.';
        }
        if ((int.tryParse(value) ?? 0) <= 0) {
          return error ?? 'Not a valid number.';
        }
        if (min != null && (int.tryParse(value) ?? 0) < min) {
          return 'This value must be at least $min';
        }
        return null;
      };

  static String? Function(String?) validateEmail({String? error}) =>
      (String? value) {
        final text = value?.trim() ?? '';
        if (text.isEmpty) {
          return error ?? 'Please a valid email address is required.';
        }
        final emailRegex =
            RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
        if (!emailRegex.hasMatch(text)) {
          return error ?? '$text is not a valid email.';
        }
        return null;
      };

  static String? Function(dynamic) validateString(
          {String? error,
          bool avoidSpecialCharacters = false,
          int? nameLenth}) =>
      (value) {
        if (value == null || value.isEmpty || value.trim().isEmpty) {
          return error ?? 'Field is required.';
        }
        if (avoidSpecialCharacters && (!validCharacters.hasMatch(value))) {
          return 'Character not allowed';
        }
        if (nameLenth != null && value.toString().length < nameLenth) {
          return 'Minimum of 3 characters.';
        }
        return null;
      };

  static String? Function(String?) validatePlainPassword(
          {String? error, int min = 8}) =>
      (String? value) {
        if (value == null || value.isEmpty || value.trim().isEmpty) {
          return error ?? 'A valid password is required';
        }
        if (value.length < 8) {
          return error ?? 'Password must be at least $min characters';
        }
        if (!RegExp(r'^(?=.*?[A-Z])').hasMatch(value)) {
          return error ?? 'Password must have one UPPERCASE character';
        }
        if (!RegExp(r'^(?=.*?[!@#\$&*~])').hasMatch(value)) {
          return error ??
              'Password must have one unique character (e.g: @#%&*?)';
        }
        return null;
      };

  static String? Function(String?) validatePin(
          {String? error, int min = 4, int max = 6}) =>
      (String? value) {
        if (value == null || value.isEmpty || value.trim().isEmpty) {
          return error ?? 'A valid pin is required';
        }
        if (value.length < min || value.length > max) {
          return error ?? 'The pin must be at least $min characters.';
        }
        return null;
      };

  static String? Function(File) validateFile({String? error}) => (File file) {
        if (file.path.isEmpty) return error ?? 'Invalid File.';
        return null;
      };

  static String sanitizeNumber(String mobile, String phoneCode) {
    String sanitizedNumber = mobile.trim();
    sanitizedNumber = sanitizedNumber.replaceAll("+", "");
    sanitizedNumber = sanitizedNumber.replaceAll(RegExp(r'[^0-9]'), '');
    phoneCode = phoneCode.replaceAll('+', '');
    final regex = RegExp("^($phoneCode)+");
    sanitizedNumber = sanitizedNumber.replaceAll(regex, phoneCode);
    if (regex.hasMatch(sanitizedNumber)) {
      sanitizedNumber = sanitizedNumber.substring(phoneCode.length);
    }
    if (sanitizedNumber.startsWith('0')) {
      sanitizedNumber = sanitizedNumber.replaceFirst('0', '');
    }
    return "+$phoneCode$sanitizedNumber";
  }
}
