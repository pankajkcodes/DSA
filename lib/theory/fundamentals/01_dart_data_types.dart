/*
  ==============================================================================
  📌 FUNDAMENTALS 1: DART 3 TYPE SYSTEM & NULL SAFETY CHEAT SHEET
  ==============================================================================

  ⚡ 30-SECOND DAILY REVISION CHEAT SHEET
  ------------------------------------------------------------------------------
  1. Primitive Value Types:
     - int:      64-bit signed integer (e.g., -5, 0, 42).
     - double:   64-bit IEEE floating point (e.g., 3.14).
     - num:      Common supertype of int and double.
     - bool:     true / false (strictly checked, no truthy/falsy coercion).
     - String:   UTF-16 code units sequence.

  2. Core Collection Types:
     - List<T>:  Ordered dynamic array [1, 2, 3].
     - Set<T>:   Unique unordered collection {1, 2, 3}.
     - Map<K,V>: Key-Value dictionary {"id": 101}.

  3. Dart 3 Modern Constructs:
     - Records:  Lightweight, type-safe tuples: `(int, String) user = (1, "Alex");`
     - Pattern Matching: `var (x, y) = pair;`

  4. Null Safety Operators:
     - `Type?`:  Variable can be null.
     - `expr?.`: Safe navigation (short-circuits if null).
     - `expr!`:  Null assertion (throws if null - use with caution).
     - `a ?? b`: Null-coalescing (returns b if a is null).
     - `a ??= b`: Assigns b to a only if a is null.
*/

void main() {
  print("=" * 60);
  print("🚀 RUNNING DART 3 TYPES & NULL SAFETY EXAMPLES");
  print("=" * 60);

  // 1. Records & Tuples (Dart 3 feature great for DSA returning multiple values)
  print("\n▶ 1. Dart 3 Records (Multiple Return Values without Classes):");
  (int, int) findMinMax(List<int> numbers) {
    int minVal = numbers[0];
    int maxVal = numbers[0];
    for (int n in numbers) {
      if (n < minVal) minVal = n;
      if (n > maxVal) maxVal = n;
    }
    return (minVal, maxVal); // returns a record!
  }

  var (minimum, maximum) = findMinMax([4, 1, 9, -2, 7, 15]);
  print("  Input: [4, 1, 9, -2, 7, 15]");
  print("  Destructured Record -> Min: $minimum, Max: $maximum");

  // 2. Null Safety Operators
  print("\n▶ 2. Null-Safety Idioms for DSA:");
  String? nullableName;
  String displayName = nullableName ?? "Guest";
  print("  Null-coalescing: '$displayName'");

  int? counter;
  counter ??= 0; // initialize if null
  counter++;
  print("  Conditional assignment (??=): $counter");

  // 3. Integer Division in Dart
  print("\n▶ 3. Division Operators (Vital for DSA calculations):");
  print("  Normal Division (5 / 2):   ${5 / 2}  (returns double: 2.5)");
  print("  Integer Division (5 ~/ 2):  ${5 ~/ 2} (returns int: 2 - use for mid in Binary Search!)");
  print("  Modulo Operator (5 % 2):    ${5 % 2}  (returns int: 1 - remainder)");

  // ---------------------------------------------------------------------------
  // 🧠 DAILY MENTAL MODEL:
  // ---------------------------------------------------------------------------
  print("\n" + "=" * 60);
  print("💡 DAILY MENTAL MODEL:");
  print("  • In Binary Search: ALWAYS use `~/ 2` (truncating division) not `/ 2`.");
  print("  • Need to return (index, value) from a helper? ──> Use Records `(int, int)`!");
  print("=" * 60);
}
