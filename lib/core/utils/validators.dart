class Validators {
  static String? requiredField(String? value, {required String fieldName}) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }

    return null;
  }

  static String? email(String? value) {
    final requiredError = requiredField(value, fieldName: 'Email');
    if (requiredError != null) return requiredError;

    if (!value!.contains('@')) {
      return 'Enter a valid email';
    }

    return null;
  }

  static String? password(String? value) {
    final requiredError = requiredField(value, fieldName: 'Password');
    if (requiredError != null) return requiredError;

    if (value!.length < 8) {
      return 'Password must be at least 8 characters';
    }

    return null;
  }

  static String? username(String? value) {
    return requiredField(value, fieldName: 'Username');
  }

  static String? phoneNumber(String? value) {
    final requiredError = requiredField(value, fieldName: 'Phone number');
    if (requiredError != null) return requiredError;

    if (value!.trim().length < 8) {
      return 'Enter a valid phone number';
    }

    return null;
  }

  static String? confirmPassword(String? value, String password) {
    final requiredError = requiredField(value, fieldName: 'Confirm password');
    if (requiredError != null) return requiredError;

    if (value != password) {
      return 'Passwords do not match';
    }

    return null;
  }
}
