class PalindromeChecker {
  PalindromeChecker._();

  /// Returns `true` if [input] reads the same forwards and backwards
  /// after ignoring case, spaces, and non-alphanumeric characters.
  ///
  /// Examples:
  /// - `isPalindrome("kasur rusak")` -> `true`
  /// - `isPalindrome("step on no pets")` -> `true`
  /// - `isPalindrome("put it up")` -> `true`
  /// - `isPalindrome("suitmedia")` -> `false`
  static bool isPalindrome(String input) {
    final normalized = input
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]'), '');

    if (normalized.isEmpty) {
      return false;
    }

    final reversed = normalized.split('').reversed.join();
    return normalized == reversed;
  }
}
