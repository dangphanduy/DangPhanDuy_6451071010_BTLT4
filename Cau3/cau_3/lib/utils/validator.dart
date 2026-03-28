class Validator {
  static bool isInterestSelected(List<Map<String, dynamic>> interests) {
    return interests.any((item) => item['value'] == true);
  }
}
