class PalindromeModel {
  bool isPalindrome(String input) {
    String reversed = input.split('').reversed.join('');
    return input == reversed;
  }
}