import 'package:validators/validators.dart' as v;

class Validators {
  static String? nonEmpty(String? val) {
    if (val == null || val.trim().isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  static String? email(String? val) {
    if (val == null || val.trim().isEmpty) return 'Email is required';
    if (!v.isEmail(val.trim())) return 'Please enter a valid email';
    return null;
  }

  static String? password(String? val) {
    if (val == null || val.isEmpty) return 'Password is required';
    if (val.length < 6) return 'Password must be at least 6 characters';
    return null;
  }
}
