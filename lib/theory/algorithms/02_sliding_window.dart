/*
  ==============================================================================
  📌 MODULE 2: SLIDING WINDOW
  ==============================================================================

  🎨 VISUAL STEP-BY-STEP TRACE (Fixed Window K = 3):

  Array: [ 2,  1,  5,  1,  3,  2 ],  K = 3

  Step 1: ┌───────────┐
          │ 2   1   5 │  1   3   2   ──> Sum = 8
          └───────────┘
            L       R
  Step 2:       ┌───────────┐
            2   │ 1   5   1 │  3   2   ──> Slide: Drop 2, Add 1 ──> Sum = 7
                └───────────┘
                  L       R
  Step 3:           ┌───────────┐
            2   1   │ 5   1   3 │  2   ──> Slide: Drop 1, Add 3 ──> Sum = 9 (MAX! 🏆)
                    └───────────┘
                      L       R
  Step 4:               ┌───────────┐
            2   1   5   │ 1   3   2 │  ──> Slide: Drop 5, Add 2 ──> Sum = 6
                        └───────────┘
                          L       R

  ⚡ 30-SECOND DAILY REVISION CHEAT SHEET
  ------------------------------------------------------------------------------
  • Core Goal:      Convert O(n * k) or O(n²) contiguous range problems into O(n).
  • Formula:        Add right element, drop left element: sum += arr[i] - arr[i - k].
  • Time:           O(n) — Each element is touched at most twice.
  • Space:          O(1) for fixed windows.
*/

import 'dart:math';

void main() {
  print("=" * 65);
  print("  🪟 SLIDING WINDOW: VISUAL TRACES & CODE PATTERNS");
  print("=" * 65);

  print("""
  🎨 VISUAL SLIDING WINDOW MECHANICS:
  Step 1: [ 2   1   5 ] 1   3   2   ──> Initial Window Sum = 8
  Step 2:   2 [ 1   5   1 ] 3   2   ──> Drop 2, Add 1  ──> Sum = 7
  Step 3:   2   1 [ 5   1   3 ] 2   ──> Drop 1, Add 3  ──> Sum = 9 (MAX! 🏆)
  Step 4:   2   1   5 [ 1   3   2 ] ──> Drop 5, Add 2  ──> Sum = 6
  """);

  // ---------------------------------------------------------------------------
  // PATTERN 1: FIXED WINDOW OF SIZE K
  // ---------------------------------------------------------------------------
  print("─" * 65);
  print("▶ PATTERN 1: Fixed Window of Size K (Max Subarray Sum)");
  List<int> nums = [2, 1, 5, 1, 3, 2];
  int k = 3;

  int currentSum = 0;
  for (int i = 0; i < k; i++) currentSum += nums[i];
  int maxSum = currentSum;

  print("  Initial window 0..${k - 1}: sum = $currentSum");
  for (int i = k; i < nums.length; i++) {
    int dropped = nums[i - k];
    int added = nums[i];
    currentSum += added - dropped;
    maxSum = max(maxSum, currentSum);
    print("  Slide to $i: [-$dropped, +$added] ──> Window Sum: $currentSum (Max So Far: $maxSum)");
  }
  print("  🏆 Result: Max Sum = $maxSum");

  // ---------------------------------------------------------------------------
  // PATTERN 2: VARIABLE WINDOW (Longest Unique Substring)
  // ---------------------------------------------------------------------------
  print("\n" + "─" * 65);
  print("▶ PATTERN 2: Variable Window (Longest Unique Substring)");
  String s = "abcabcbb";
  Set<String> windowSet = {};
  int left = 0;
  int maxLen = 0;
  String bestWindow = "";

  for (int right = 0; right < s.length; right++) {
    String char = s[right];
    while (windowSet.contains(char)) {
      windowSet.remove(s[left]);
      left++;
    }
    windowSet.add(char);
    if ((right - left + 1) > maxLen) {
      maxLen = right - left + 1;
      bestWindow = s.substring(left, right + 1);
    }
  }

  print("  Input: '$s'");
  print("  🏆 Longest Unique Substring: '$bestWindow' (Length: $maxLen)");

  print("\n" + "=" * 65);
  print("💡 DAILY MENTAL MODEL:");
  print("  1. 'right' pointer ALWAYS expands the window.");
  print("  2. 'left' pointer ONLY shrinks the window when a condition is violated.");
  print("  3. Window size formula: (right - left + 1)");
  print("=" * 65);
}
