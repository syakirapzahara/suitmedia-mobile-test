import 'package:flutter_test/flutter_test.dart';
import 'package:suitmedia_mobile_test/core/utils/palindrome_checker.dart';

void main() {
  group('PalindromeChecker.isPalindrome', () {
    test('returns true for palindrome examples from specification', () {
      expect(PalindromeChecker.isPalindrome('kasur rusak'), isTrue);
      expect(PalindromeChecker.isPalindrome('step on no pets'), isTrue);
      expect(PalindromeChecker.isPalindrome('put it up'), isTrue);
    });

    test('returns false for non-palindrome words', () {
      expect(PalindromeChecker.isPalindrome('suitmedia'), isFalse);
      expect(PalindromeChecker.isPalindrome('flutter'), isFalse);
    });

    test('ignores letter casing and punctuation', () {
      expect(PalindromeChecker.isPalindrome('Kasur Rusak'), isTrue);
      expect(PalindromeChecker.isPalindrome('Put it up!'), isTrue);
    });

    test('returns false for empty or whitespace-only strings', () {
      expect(PalindromeChecker.isPalindrome(''), isFalse);
      expect(PalindromeChecker.isPalindrome('   '), isFalse);
    });
  });
}
