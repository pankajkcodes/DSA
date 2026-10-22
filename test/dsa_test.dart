import 'package:flutter_test/flutter_test.dart';

void main() {
  group('DSA Core Algorithms Unit Tests', () {
    test('Two Sum (Hashing) finds correct indices', () {
      final nums = [2, 7, 11, 15];
      final target = 9;

      List<int>? twoSum(List<int> arr, int tgt) {
        final map = <int, int>{};
        for (int i = 0; i < arr.length; i++) {
          final complement = tgt - arr[i];
          if (map.containsKey(complement)) {
            return [map[complement]!, i];
          }
          map[arr[i]] = i;
        }
        return null;
      }

      final result = twoSum(nums, target);
      expect(result, equals([0, 1]));
    });

    test('Binary Search returns correct index or -1', () {
      final sorted = [1, 3, 5, 7, 9, 11];

      int binarySearch(List<int> arr, int target) {
        int left = 0, right = arr.length - 1;
        while (left <= right) {
          int mid = left + ((right - left) >> 1);
          if (arr[mid] == target) return mid;
          if (arr[mid] < target) {
            left = mid + 1;
          } else {
            right = mid - 1;
          }
        }
        return -1;
      }

      expect(binarySearch(sorted, 7), equals(3));
      expect(binarySearch(sorted, 10), equals(-1));
    });

    test('Sliding Window finds longest substring without repeating characters', () {
      int lengthOfLongestSubstring(String s) {
        final lastSeen = <String, int>{};
        int maxLen = 0;
        int left = 0;

        for (int right = 0; right < s.length; right++) {
          final char = s[right];
          if (lastSeen.containsKey(char) && lastSeen[char]! >= left) {
            left = lastSeen[char]! + 1;
          }
          lastSeen[char] = right;
          final currentLen = right - left + 1;
          if (currentLen > maxLen) maxLen = currentLen;
        }
        return maxLen;
      }

      expect(lengthOfLongestSubstring("abcabcbb"), equals(3));
      expect(lengthOfLongestSubstring("bbbbb"), equals(1));
      expect(lengthOfLongestSubstring("pwwkew"), equals(3));
    });
  });
}
