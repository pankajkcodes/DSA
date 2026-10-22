/*
  ==============================================================================
  📌 MODULE 1: HASHING & HASH MAPS
  ==============================================================================

  🎨 VISUAL ARCHITECTURE OF HASHING:

      [ KEY: "apple" ]
             │
             ▼
      ┌──────────────┐
      │ HASH FUNCTION│ ──> Generates 64-bit integer (e.g. 2847291)
      └──────────────┘
             │
             ▼ (Modulo Bucket Count: 2847291 % 8)
      ┌───────────────────┐
      │ BUCKET INDEX: [3] │ ──> Direct memory jump: O(1) instant lookup!
      └───────────────────┘
             │
             ▼
      [ VALUE: 100 ]

  ⚡ 30-SECOND DAILY REVISION CHEAT SHEET
  ------------------------------------------------------------------------------
  • Core Goal:      Transform O(n) linear search into O(1) instant jump.
  • Time Complexity: Average: Insert O(1), Search O(1), Delete O(1)
                    Worst:   O(n) if all keys collide into the same bucket.
  • Space Complexity: O(n) auxiliary space for storing buckets and entries.

  🎯 WHEN TO USE HASHING (TRIGGER WORDS)
  ------------------------------------------------------------------------------
  1. "Find if an element exists"            ──> Set.contains() in O(1)
  2. "Count occurrences / frequency"       ──> Map<Key, int> frequency counter
  3. "Pair sum equals target (Two Sum)"    ──> Map stores complement (target - current)
  4. "First non-repeating element"         ──> 2-pass Map: Pass 1 count, Pass 2 find
  5. "Subarray sum equals K"               ──> Prefix Sum + Map stores prefix frequencies
  6. "Find duplicates / check uniqueness"  ──> Set tracking seen elements
*/

void main() {
  print("=" * 65);
  print("  🧠 HASHING: VISUAL ARCHITECTURE & CODE PATTERNS");
  print("=" * 65);

  print("""
  🎨 VISUAL LOOKUP MECHANISM:
  ┌──────────────┐     ┌──────────────┐     ┌──────────────┐
  │ KEY: 'apple' │ ──> │ HASH FUNCTION│ ──> │ BUCKET [ 3 ] │ ──> VALUE: 100
  └──────────────┘     └──────────────┘     └──────────────┘
                             O(1) Direct Memory Jump!
  """);

  // ---------------------------------------------------------------------------
  // PATTERN 1: VISITED SET (Instant Duplicate Check - O(n) time, O(n) space)
  // ---------------------------------------------------------------------------
  print("─" * 65);
  print("▶ PATTERN 1: Duplicate Detection using HashSet");
  List<int> numbers = [10, 20, 30, 40, 20, 50];
  print("  Array: $numbers");

  Set<int> visited = {};
  for (int num in numbers) {
    if (visited.contains(num)) {
      print("  [!] DUPLICATE DETECTED: $num (Found in O(1) lookup!)");
      break;
    }
    visited.add(num);
  }

  // ---------------------------------------------------------------------------
  // PATTERN 2: FREQUENCY MAP (Counting Occurrences)
  // ---------------------------------------------------------------------------
  print("\n" + "─" * 65);
  print("▶ PATTERN 2: Frequency Counter");
  List<String> fruits = ["apple", "banana", "apple", "orange", "banana", "apple"];
  Map<String, int> freqMap = {};

  for (String fruit in fruits) {
    freqMap[fruit] = (freqMap[fruit] ?? 0) + 1;
  }
  print("  Items: $fruits");
  print("  Frequencies: $freqMap");

  // ---------------------------------------------------------------------------
  // PATTERN 3: COMPLEMENT LOOKUP (Two Sum Pattern - O(n) time, O(n) space)
  // ---------------------------------------------------------------------------
  print("\n" + "─" * 65);
  print("▶ PATTERN 3: Complement Lookup (Two Sum)");
  List<int> array = [2, 7, 11, 15];
  int target = 18;
  print("  Array: $array, Target: $target");

  Map<int, int> complementMap = {}; // value -> index
  for (int i = 0; i < array.length; i++) {
    int current = array[i];
    int needed = target - current;

    if (complementMap.containsKey(needed)) {
      print("  🎯 PAIR FOUND: ${array[complementMap[needed]!]} + $current = $target");
      print("  🎯 Indices: [${complementMap[needed]}, $i]");
      break;
    }
    complementMap[current] = i;
  }

  print("\n" + "=" * 65);
  print("💡 DAILY MENTAL MODEL: If you see a nested loop checking 'does X match Y':");
  print("   STOP ──> Replace inner loop with a Set or Map lookup!");
  print("=" * 65);
}
