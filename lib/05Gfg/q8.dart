/*
    You are given an integer n. Your task is to find if it is a palindrome.

    Examples: Input: n = 555, Output: true
    Explanation: The number 555 reads the same backward as forward, so it is a palindrome.

    Input: n = 123, Output: false
    Explanation: The number 123 reads differently backward (321), so it is not a palindrome.

    Input: n = -121, Output: true
    Explanation: if number is palindrome, mainly ignore sign.

 */
void main() {
  // STRING
  isStringPalindrome(String s) {
    int left = 0;
    int right = s.length - 1;

    List<String> sArr = s.split('');

    while (left < right) {
      if (sArr[left] == sArr[right]) {
        left++;
        right--;
      } else {
        return false;
      }
    }

    return true;
  }

  isNumberPalindrome(int n) {
    int originalNumber = n;
    int reverseNumber = 0;

    while (n > 0) {
      int lastDigit = n % 10;
      print("Last Digit: $lastDigit");
      reverseNumber = (reverseNumber * 10 + lastDigit).toInt();
      print("reverseNumber: $reverseNumber");
      n = (n / 10).toInt();
      print("RemainingNumber : $n\n");
    }

    if (originalNumber != reverseNumber) {
      return false;
    }

    return true;
  }

  // String s = "abba"; //Output: true
  // String s = "abc"; //Output: false

  // print("Output : ${isStringPalindrome(s)}");

  // int n = 555; //Output: true
  int n = 123; //Output: false
  print("Output : ${isNumberPalindrome(n)}");
}
