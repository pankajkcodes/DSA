/*
  Problem: Reverse Array in Groups (GFG)
  Pattern: Two Pointers (Chunked In-Place Swap)
  Time:  O(n) | Space: O(1)
  Key Trick: Step `i` by `k`, and set `right = min(i + k - 1, arr.length - 1)`.
*/

import 'dart:math';

List<int> reverseInGroups(List<int> arr, int k) {
  for (int i = 0; i < arr.length; i += k) {
    int left = i;
    int right = min(i + k - 1, arr.length - 1);

    while (left < right) {
      final int temp = arr[left];
      arr[left] = arr[right];
      arr[right] = temp;
      left++;
      right--;
    }
  }
  return arr;
}

void main() {
  final arr1 = [1, 2, 3, 4, 5];
  final arr2 = [5, 6, 8, 9];

  print('Input [1,2,3,4,5], k=3 -> ${reverseInGroups(arr1, 3)}');
  print('Input [5,6,8,9],   k=5 -> ${reverseInGroups(arr2, 5)}');
}
