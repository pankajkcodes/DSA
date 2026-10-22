/*
  ==============================================================================
  📌 DATA STRUCTURE 2: HASHMAP & HASHSET (DART COLLECTION)
  ==============================================================================

  ⚡ 30-SECOND DAILY REVISION CHEAT SHEET
  ------------------------------------------------------------------------------
  • What is it?     Key-Value store backed by an array of buckets and hash codes.
  • Time Complexity:
    - Insert:   map[key] = val        ──> O(1) Average
    - Lookup:   map[key]              ──> O(1) Average
    - Contains: map.containsKey(key)  ──> O(1) Average
    - Delete:   map.remove(key)       ──> O(1) Average
    - Worst:    O(n) if all keys hash to the exact same bucket.
  • Dart Truth:
    - Default `{}` in Dart creates a `LinkedHashMap` (preserves insertion order).
    - `HashMap` from `dart:collection` does NOT preserve order (faster for pure DSA).
    - `Set` in Dart is backed by a hash map where values are dummy sentinels.

  🎯 ESSENTIAL DART MAP METHODS FOR DSA:
  1. `map.putIfAbsent(key, () => initialValue)`
  2. `map.update(key, (count) => count + 1, ifAbsent: () => 1)`
  3. `map[key] = (map[key] ?? 0) + 1`  (🔥 Cleanest frequency counter in Dart)
*/

import 'dart:collection';

void main() {
  print("=" * 60);
  print("🚀 RUNNING HASHMAP & HASHSET OPERATIONS & PATTERNS");
  print("=" * 60);

  // 1. Map vs HashMap
  print("\n▶ 1. Standard Map vs Explicit HashMap:");
  Map<String, int> standardMap = {}; // LinkedHashMap
  HashMap<String, int> pureHashMap = HashMap(); // Pure HashMap

  standardMap["Charlie"] = 80;
  standardMap["Alice"] = 95;
  standardMap["Bob"] = 90;

  print("  Standard Map (maintains insertion order): ${standardMap.keys.toList()}");

  pureHashMap["Charlie"] = 80;
  pureHashMap["Alice"] = 95;
  pureHashMap["Bob"] = 90;
  print("  HashMap (optimized lookup): $pureHashMap");

  // 2. The 3 Idiomatic Frequency Counter Patterns in Dart
  print("\n▶ 2. Frequency Counting in Dart (Clean vs Fast):");
  List<String> fruits = ["apple", "banana", "apple", "orange", "apple", "banana"];

  // Pattern A: Null-coalescing (Most popular & readable in Dart)
  Map<String, int> freqA = {};
  for (var fruit in fruits) {
    freqA[fruit] = (freqA[fruit] ?? 0) + 1;
  }
  print("  Pattern A (Null-coalescing '??'): $freqA");

  // Pattern B: map.update()
  Map<String, int> freqB = {};
  for (var fruit in fruits) {
    freqB.update(fruit, (val) => val + 1, ifAbsent: () => 1);
  }
  print("  Pattern B (map.update): $freqB");

  // 3. Iteration Idioms
  print("\n▶ 3. Iterating Map Entries efficiently:");
  for (var entry in freqA.entries) {
    print("  Key: '${entry.key}' -> Count: ${entry.value}");
  }

  // ---------------------------------------------------------------------------
  // 🧠 DAILY MENTAL MODEL:
  // ---------------------------------------------------------------------------
  print("\n" + "=" * 60);
  print("💡 DAILY MENTAL MODEL:");
  print("  • Need to count things? ──> Map<Key, int>");
  print("  • Need to check existence? ──> Set<Key>");
  print("  • Need pair complement? ──> Map<NeededKey, OriginalIndex>");
  print("=" * 60);
}
