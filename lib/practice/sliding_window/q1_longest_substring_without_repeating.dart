/*
  Problem: Longest Substring Without Repeating Characters (LeetCode 3)
  Pattern: Variable-Size Sliding Window + HashMap
  Brute Force: O(n^3) time, O(n) space (check all substrings for uniqueness)
  Optimal:     O(n) time, O(min(n, charset)) space (sliding window with lastSeen map)
  Key Trick:   When a character repeats inside the current window, jump `left` to `lastSeen[char]! + 1`.
*/

/// Brute Force: Generate all substrings and check whether all characters are unique.
int longestSubstringBrute(String s) {
  bool allUnique(String str) {
    final Set<String> seen = {};
    for (int i = 0; i < str.length; i++) {
      if (!seen.add(str[i])) return false;
    }
    return true;
  }

  int maxLength = 0;
  for (int i = 0; i < s.length; i++) {
    for (int j = i; j < s.length; j++) {
      final String sub = s.substring(i, j + 1);
      if (allUnique(sub) && sub.length > maxLength) {
        maxLength = sub.length;
      }
    }
  }
  return maxLength;
}

/// Optimal: Sliding window tracking the last seen index of each character.
int longestSubstringOptimal(String s) {
  final Map<String, int> lastSeen = {};
  int maxLength = 0;
  int left = 0;

  for (int right = 0; right < s.length; right++) {
    final String ch = s[right];
    if (lastSeen.containsKey(ch) && lastSeen[ch]! >= left) {
      left = lastSeen[ch]! + 1;
    }
    lastSeen[ch] = right;
    final int windowLen = right - left + 1;
    if (windowLen > maxLength) {
      maxLength = windowLen;
    }
  }

  return maxLength;
}

void main() {
  const message = 'abcabcbb';
  print('Brute   ("$message"): ${longestSubstringBrute(message)}');
  print('Optimal ("$message"): ${longestSubstringOptimal(message)}');
  print('Optimal ("pwwkew")  : ${longestSubstringOptimal("pwwkew")}');
}
