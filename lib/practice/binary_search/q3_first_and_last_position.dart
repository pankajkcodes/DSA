/*
  Problem: Find First and Last Position of Element in Sorted Array (LeetCode 34)
  Pattern: Binary Search (Lower Bound + Upper Bound)
  Brute Force: O(n) time, O(1) space (linear scan)
  Optimal:     O(log n) time, O(1) space (two binary searches)
  Key Trick:   When nums[mid] == target, record answer and keep searching left (for first) or right (for last).
*/

/// Brute Force: Linear scan to track first and last matching index.
List<int> firstAndLastBrute(List<int> nums, int target) {
  int first = -1;
  int last = -1;

  for (int i = 0; i < nums.length; i++) {
    if (nums[i] == target) {
      if (first == -1) first = i;
      last = i;
    }
  }

  return [first, last];
}

/// Optimal: Two binary searches — one biased left for first, one biased right for last.
List<int> firstAndLastOptimal(List<int> nums, int target) {
  int findBound(bool findFirst) {
    int left = 0;
    int right = nums.length - 1;
    int bound = -1;

    while (left <= right) {
      final int mid = left + (right - left) ~/ 2;
      if (nums[mid] == target) {
        bound = mid;
        if (findFirst) {
          right = mid - 1;
        } else {
          left = mid + 1;
        }
      } else if (nums[mid] < target) {
        left = mid + 1;
      } else {
        right = mid - 1;
      }
    }

    return bound;
  }

  return [findBound(true), findBound(false)];
}

void main() {
  final nums1 = [5, 7, 7, 8, 8, 8, 10];
  final nums2 = [2, 4, 6, 8, 8, 8, 11, 13];

  print('Brute   (target 8): ${firstAndLastBrute(nums2, 8)}');
  print('Optimal (target 8): ${firstAndLastOptimal(nums1, 8)}');
  print('Optimal (target 6): ${firstAndLastOptimal(nums1, 6)}');
}
