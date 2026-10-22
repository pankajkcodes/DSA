/*
    Given two numbers a and b, find kth digit from right of ab.

    Example 1: Input: a = 3, b = 3, k = 1, Output: 7
    Explanation: 33 = 27 and 1st digit from right is 7

    Input: a = 5, b = 2, k = 2, Output: 2
    Explanation: 52 = 25 and second digit from right is 2.

    Constraints: 1 <= a,b <= 15, 1 <= k <= digits in ab
 */

void main() {
  int power(int a, int b) {
    int result = 1;
    for (int i = 0; i < b; i++) {
      result = result * a;
    }
    return result;
  }

  kthDigit(a, b, k) {
    int number = power(a, b);
    // int result
    // Repeat integer division by 10, \(k-1\) times.
    for (int i = 1; i < k; i++) {
      number = number ~/ 10;
    }

    return number % 10;
  }

  int a = 3;
  int b = 3;
  int k = 2; // Output: 7

  print("Output: ${kthDigit(a, b, k)}");
}
