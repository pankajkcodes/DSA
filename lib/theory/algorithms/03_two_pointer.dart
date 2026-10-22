/*
  ==============================================================================
  📌 MODULE 3: TWO POINTERS TECHNIQUE
  ==============================================================================

  🎨 VISUAL STEP-BY-STEP TRACE (Opposite Converging):

  Sorted Array: [ 1,  2,  4,  6,  8,  11,  15 ],  Target = 14

  Step 1: [ 1 ] ──>                   <── [ 15 ]  Sum: 16 > 14 (Too Big! Move Right ←)
            L                               R
  Step 2: [ 1 ] ──>             <── [ 11 ]        Sum: 12 < 14 (Too Small! Move Left →)
            L                         R
  Step 3:       [ 2 ] ──>       <── [ 11 ]        Sum: 13 < 14 (Too Small! Move Left →)
                  L                   R
  Step 4:             [ 4 ] ──> <── [ 11 ]        Sum: 15 > 14 (Too Big! Move Right ←)
                        L             R
  Step 5:                   [ 6 ] ═ [ 8 ]         Sum: 14 == 14 ──> MATCH FOUND! 🎯
                              L       R

  ⚡ 30-SECOND DAILY REVISION CHEAT SHEET
  ------------------------------------------------------------------------------
  • Core Goal:      Eliminate nested loops O(n²) down to linear O(n).
  • Two Architectures:
    1. Converging:    left = 0, right = n - 1 (Pairs, Palindromes, Max Water)
    2. Fast & Slow:   slow = 0, fast = 0 (In-place remove, zero shifting)
  • Time:           O(n) | Space: O(1) in-place
*/

void main() {
  print("=" * 65);
  print("  👉 TWO POINTERS: VISUAL TRACES & CODE PATTERNS");
  print("=" * 65);

  print("""
  🎨 VISUAL STEP-BY-STEP TRACE (Target = 14):
  Step 1: [ 1 ] ──>                   <── [ 15 ]  Sum: 16 > 14 ──> R moves left  ◀
  Step 2: [ 1 ] ──>             <── [ 11 ]        Sum: 12 < 14 ──> L moves right ▶
  Step 3:       [ 2 ] ──>       <── [ 11 ]        Sum: 13 < 14 ──> L moves right ▶
  Step 4:             [ 4 ] ──> <── [ 11 ]        Sum: 15 > 14 ──> R moves left  ◀
  Step 5:                   [ 6 ] ═ [ 8 ]         Sum: 14 == 14 ──> MATCH FOUND! 🎯
  """);

  // ---------------------------------------------------------------------------
  // PATTERN 1: CONVERGING POINTERS (Two Sum on Sorted Array)
  // ---------------------------------------------------------------------------
  print("─" * 65);
  print("▶ PATTERN 1: Converging Pointers (Pair Sum on Sorted Array)");
  List<int> sorted = [1, 2, 4, 6, 8, 11, 15];
  int target = 14;

  int left = 0;
  int right = sorted.length - 1;

  while (left < right) {
    int sum = sorted[left] + sorted[right];
    print("  Comparing arr[$left]=${sorted[left]} + arr[$right]=${sorted[right]} = $sum");

    if (sum == target) {
      print("  🎯 MATCH FOUND: ${sorted[left]} + ${sorted[right]} = $target (Indices: [$left, $right])");
      break;
    } else if (sum < target) {
      left++;
    } else {
      right--;
    }
  }

  // ---------------------------------------------------------------------------
  // PATTERN 2: FAST & SLOW POINTERS (In-Place Deduplication)
  // ---------------------------------------------------------------------------
  print("\n" + "─" * 65);
  print("▶ PATTERN 2: Fast & Slow Pointers (In-Place Deduplication)");
  List<int> nums = [1, 1, 2, 2, 3, 4, 4, 5];
  print("  Original Array: $nums");

  int slow = 0;
  for (int fast = 1; fast < nums.length; fast++) {
    if (nums[fast] != nums[slow]) {
      slow++;
      nums[slow] = nums[fast];
    }
  }
  print("  Unique Count: ${slow + 1}");
  print("  Modified Array: ${nums.sublist(0, slow + 1)}");

  print("\n" + "=" * 65);
  print("💡 DAILY MENTAL MODEL:");
  print("  • Sorted array pairs? ──> Converging (L=0, R=n-1)");
  print("  • Modify array in-place without memory? ──> Fast & Slow");
  print("=" * 65);
}
