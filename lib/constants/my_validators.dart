class MyValidators {
  static String? upLoadProductTexts({
    String? value,
    String? toBeRetunedString,
  }) {
    if (value!.isEmpty) {
      return toBeRetunedString;
    }
    return null;
  }
}
