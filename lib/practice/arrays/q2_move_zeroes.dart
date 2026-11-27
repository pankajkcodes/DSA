/*
  Problem: Move Zeroes (LeetCode 283)
  Pattern: Two Pointers (In-place overwrite)
  Brute Force: O(n) time, O(n) space (temporary lists)
  Optimal:     O(n) time, O(1) space (in-place nonZeroIndex write)
  Key Trick:   Track `nonZeroIndex` for non-zero elements, then fill remaining slots with 0.
*/

/// Brute Force: Collect non-zero elements and zeros in separate lists, then combine.
List<int> moveZeroesBrute(List<int> nums) {
  final List<int> nonZero = [];
  final List<int> zeros = [];

  for (final e in nums) {
    if (e == 0) {
      zeros.add(0);
    } else {
      nonZero.add(e);
    }
  }

  nonZero.addAll(zeros);
  return nonZero;
}

/// Optimal: Overwrite non-zero elements in-place from index 0, then pad zeros at the end.
List<int> moveZeroesOptimal(List<int> arr) {
  int nonZeroIndex = 0;

  for (int i = 0; i < arr.length; i++) {
    if (arr[i] != 0) {
      arr[nonZeroIndex] = arr[i];
      nonZeroIndex++;
    }
  }

  while (nonZeroIndex < arr.length) {
    arr[nonZeroIndex++] = 0;
  }

  return arr;
}

void main() {
  final arr1 = [1, 0, 2, 3, 0, 4, 0, 1];
  final arr2 = [1, 2, 0, 4, 3, 0, 5, 0];

  print('Brute   : ${moveZeroesBrute(arr1)}');
  print('Optimal : ${moveZeroesOptimal(List.of(arr2))}');
}
