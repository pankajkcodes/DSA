/*
  Problem: Contains Duplicate (LeetCode 217)
  Pattern: Hashing (Visited Set / Frequency Map)
  Brute Force: O(n^2) time, O(1) space (nested comparison)
  Optimal:     O(n) time, O(n) space (HashSet / HashMap early exit)
  Key Trick:   `seen.add(x)` returns false immediately if `x` is already in the Set.
*/

/// Brute Force: Compare each element against all elements to its right.
bool containsDuplicateBrute(List<int> nums) {
  for (int i = 0; i < nums.length; i++) {
    for (int j = i + 1; j < nums.length; j++) {
      if (nums[i] == nums[j]) return true;
    }
  }
  return false;
}

/// Optimal (Map): Track seen numbers in a Map with early exit on first duplicate.
bool containsDuplicateMap(List<int> nums) {
  final Map<int, bool> seen = {};
  for (final num in nums) {
    if (seen.containsKey(num)) return true;
    seen[num] = true;
  }
  return false;
}

/// Optimal (Set): Cleanest Dart idiom using `Set.add`.
bool containsDuplicateSet(List<int> nums) {
  final Set<int> seen = {};
  for (final num in nums) {
    if (!seen.add(num)) return true;
  }
  return false;
}

void main() {
  final nums1 = [1, 2, 3, 1];
  final nums2 = [1, 2, 3, 4];

  print('Brute (nums1): ${containsDuplicateBrute(nums1)}');
  print('Map   (nums2): ${containsDuplicateMap(nums2)}');
  print('Set   (nums1): ${containsDuplicateSet(nums1)}');
}
