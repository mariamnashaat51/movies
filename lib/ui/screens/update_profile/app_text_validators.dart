class AppValidators {
  static String? name(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your name';
    }
    return null;
  }

  static String? phone(String? value) {
    final phone = value?.trim() ?? '';

    if (phone.isEmpty) {
      return 'Please enter your phone number';
    }
    if (!RegExp(r'^01[0125][0-9]{8}$').hasMatch(phone)) {
      return 'Please enter a valid phone number';
    }
    return null;
  }
}