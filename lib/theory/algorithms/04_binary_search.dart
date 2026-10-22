/*
  ==============================================================================
  📌 MODULE 4: BINARY SEARCH BLUEPRINT
  ==============================================================================

  🎨 VISUAL STEP-BY-STEP TRACE (Halving Search Space):

  Sorted Array: [ 10,  20,  30,  40,  50,  60,  70 ],  Target = 60

  Step 1: [ 10   20   30 ]   ( 40 )   [ 50   60   70 ]
            L                 MID                  R
          40 < 60 ──> Target is on the RIGHT ──> DISCARD LEFT HALF ❌

  Step 2:                    [ 50 ]   ( 60 )   [ 70 ]
                               L       MID       R
          60 == 60 ──> MATCH FOUND AT INDEX 5! 🎯

  ⚡ 30-SECOND DAILY REVISION CHEAT SHEET
  ------------------------------------------------------------------------------
  • Core Goal:      Find target or boundary in O(log n) time.
  • Prerequisite:   Search space MUST be SORTED or MONOTONIC.
  • Safe Mid Formula: mid = left + (right - left) ~/ 2  (prevents overflow)
  • Time:           O(log n) | Space: O(1) iterative
*/

void main() {
  print("=" * 65);
  print("  🎯 BINARY SEARCH: VISUAL TRACES & CODE PATTERNS");
  print("=" * 65);

  print("""
  🎨 VISUAL HALVING OF SEARCH SPACE (Target = 60):
  Step 1: [ 10   20   30 ]  ( 40 )  [ 50   60   70 ] ──> 40 < 60: Discard Left ❌
            L                MID                 R
  Step 2:                   [ 50 ]  ( 60 )  [ 70 ]     ──> 60 == 60: FOUND! 🎯
                              L      MID      R
  """);

  // ---------------------------------------------------------------------------
  // PATTERN 1: EXACT MATCH
  // ---------------------------------------------------------------------------
  print("─" * 65);
  print("▶ PATTERN 1: Exact Match Binary Search");
  List<int> sorted = [10, 20, 30, 40, 50, 60, 70];
  int target = 60;

  int left = 0, right = sorted.length - 1;
  int foundIndex = -1;

  while (left <= right) {
    int mid = left + (right - left) ~/ 2;
    print("  Range: [$left..$right] ──> Checking mid index $mid (value: ${sorted[mid]}) vs target: $target");

    if (sorted[mid] == target) {
      foundIndex = mid;
      break;
    } else if (sorted[mid] < target) {
      left = mid + 1;
    } else {
      right = mid - 1;
    }
  }
  print("  🎯 Result: Found at index $foundIndex (Value: ${sorted[foundIndex]})");

  // ---------------------------------------------------------------------------
  // PATTERN 2: LOWER BOUND (First element >= target)
  // ---------------------------------------------------------------------------
  print("\n" + "─" * 65);
  print("▶ PATTERN 2: Lower Bound (Search Insert Position)");
  List<int> arr = [10, 20, 25, 25, 25, 40, 50];
  int key = 25;

  int l = 0, r = arr.length - 1;
  int lb = arr.length;

  while (l <= r) {
    int mid = l + (r - l) ~/ 2;
    if (arr[mid] >= key) {
      lb = mid;
      r = mid - 1; // Try to find an earlier index to the left
    } else {
      l = mid + 1;
    }
  }
  print("  Array: $arr, Target: $key");
  print("  🎯 Lower Bound index: $lb (Value: ${arr[lb]})");

  print("\n" + "=" * 65);
  print("💡 DAILY MENTAL MODEL:");
  print("  • Sorted array? ALWAYS think Binary Search first.");
  print("  • Lower Bound: if (arr[mid] >= target) { ans = mid; right = mid - 1; }");
  print("=" * 65);
}
