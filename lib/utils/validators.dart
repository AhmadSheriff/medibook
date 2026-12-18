import '../variant.dart';

String? validatePatientName(String? v) {
  if (v == null || v.trim().isEmpty) {
    return "Enter the patient name";
  }
  return null;
}

String? validatePhone(String? v) {
  if (v == null || v.trim().isEmpty) {
    return "Enter a phone number";
  }
  if (!RegExp('^$phonePrefix\\d{8}\$').hasMatch(v)) {
    return 'Enter a phone number';
  }

  if (!RegExp('^${RegExp.escape(phonePrefix)}\\d{8}\$').hasMatch(v.trim())) {
    return 'Enter a phone number';
  }

  return null;
}

String? validateDate(String? v) {
  if (v == null || v.trim().isEmpty) {
    return "Choose a date";
  }
  return null;
}

String? validateTime(String? v) {
  if (v == null || v.trim().isEmpty) {
    return "Choose a time";
  }
  return null;
}
