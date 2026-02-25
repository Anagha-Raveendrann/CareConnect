class Validators {
  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return "Phone number required";
    }
    if (value.length != 10) {
      return "Enter valid phone number";
    }
    return null;
  }
}