Map<String, String> extractMainText(String input) {
  final RegExp regex = RegExp(r'\(([^)]+)\)');
  final match = regex.firstMatch(input);

  if (match != null) {
    String insideParentheses = match.group(1) ?? '';

    String mainText = input.replaceAll(match.group(0)!, '').trim();

    return {
      'mainText': mainText,
      'parenthesesContent': insideParentheses,
    };
  } else {
    return {
      'mainText': input,
      'parenthesesContent': '',
    };
  }
}
