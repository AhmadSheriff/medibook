import '../variant.dart';

String? validatePatientName(String? v) {
  if (v == null || v.trim().isEmpty) {
    return "Enter patient name";
  }
  return null;
}

String? validatePhone(String? v) {
  if (v == null || v.trim().isEmpty) {
    return "Enter phone number";
  }
  if (!RegExp('^$phonePrefix\\d{8}\$').hasMatch(v)) {
    return 'Enter a phone number';
  }
  return null;
}

String? validateDate(String? v) {
  if (v == null || v.trim().isEmpty) {
    return "Choose date";
  }
  return null;
}

String? validateTime(String? v) {
  if (v == null || v.trim().isEmpty) {
    return "Choose time";
  }
  return null;
}
