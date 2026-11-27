/*
  ==============================================================================
  📌 MODULE 6: MONOTONIC STACK
  ==============================================================================

  🎨 VISUAL STEP-BY-STEP TRACE (Next Greater Element):

  Temperatures: [ 73, 74, 75, 71, 69, 72 ]

  i=0 (73): stack=[0]
  i=1 (74): 74 > 73 -> pop 0, ans[0] = 1-0 = 1 | stack=[1]
  i=2 (75): 75 > 74 -> pop 1, ans[1] = 2-1 = 1 | stack=[2]
  i=3 (71): 71 < 75 -> push 3                  | stack=[2, 3]
  i=4 (69): 69 < 71 -> push 4                  | stack=[2, 3, 4]
  i=5 (72): 72 > 69 -> pop 4, ans[4] = 5-4 = 1
            72 > 71 -> pop 3, ans[3] = 5-3 = 2 | stack=[2, 5]

  ⚡ 30-SECOND DAILY REVISION CHEAT SHEET
  ------------------------------------------------------------------------------
  • Core Goal:      Convert O(n²) "next greater/smaller" scans into O(n).
  • Key Rule:       Store INDICES in the stack, not values.
  • Monotonic Dec:  Pop while `arr[i] > arr[stack.last]`  -> Next Greater
  • Monotonic Inc:  Pop while `arr[i] <= arr[stack.last]` -> Next Smaller/Equal
  • Time:           O(n) — Each index is pushed once and popped at most once.
  • Space:          O(n) for the stack.
*/

void main() {
  print('=' * 65);
  print('  🥞 MONOTONIC STACK: NEXT GREATER & NEXT SMALLER');
  print('=' * 65);

  // PATTERN 1: Next Greater Distance (Daily Temperatures)
  final temps = [73, 74, 75, 71, 69, 72, 76, 73];
  final waitDays = List.filled(temps.length, 0);
  final decStack = <int>[];

  for (int i = 0; i < temps.length; i++) {
    while (decStack.isNotEmpty && temps[i] > temps[decStack.last]) {
      final prev = decStack.removeLast();
      waitDays[prev] = i - prev;
    }
    decStack.add(i);
  }
  print('▶ Next Greater Wait Days: $waitDays');

  // PATTERN 2: Next Smaller or Equal (Discount Prices)
  final prices = [8, 4, 6, 2, 3];
  final finalPrices = List.of(prices);
  final incStack = <int>[];

  for (int i = 0; i < prices.length; i++) {
    while (incStack.isNotEmpty && prices[i] <= prices[incStack.last]) {
      final prev = incStack.removeLast();
      finalPrices[prev] -= prices[i];
    }
    incStack.add(i);
  }
  print('▶ Final Prices After Discount: $finalPrices');
}
