/*
  ==============================================================================
  📌 DATA STRUCTURE 1: DYNAMIC ARRAY (DART LIST)
  ==============================================================================

  ⚡ 30-SECOND DAILY REVISION CHEAT SHEET
  ------------------------------------------------------------------------------
  • What is it?     Contiguous block of memory holding ordered, indexable elements.
  • Time Complexity:
    - Index Access:   list[i]              ──> O(1) Instant
    - Append at End:  list.add(item)       ──> O(1) Amortized (O(n) on capacity double)
    - Pop from End:   list.removeLast()    ──> O(1)
    - Insert/Delete:  list.insert(0, item) ──> O(n) Heavy! Requires shifting all elements
    - Search:         list.contains(item)  ──> O(n) Linear scan
  • Memory Model:
    When capacity is full, Dart allocates a new array of 1.5x–2x size and copies
    all existing elements over.

  🎯 GOLDEN DSA RULE:
  Never do `list.insert(0, item)` or `list.removeAt(0)` inside a loop!
  It turns an O(n) algorithm into O(n²)! Use a Queue / Deque or two pointers instead.
*/

void main() {
  print("=" * 60);
  print("🚀 RUNNING DART LIST (DYNAMIC ARRAY) OPERATIONS & PATTERNS");
  print("=" * 60);

  // 1. Basic Operations
  List<int> numbers = [10, 20, 30, 40];
  print("\n▶ 1. Basic CRUD Operations:");
  numbers.add(50); // O(1)
  print("  After add(50): $numbers (Length: ${numbers.length})");

  numbers[2] = 99; // O(1) index update
  print("  After updating index 2 to 99: $numbers");

  int lastItem = numbers.removeLast(); // O(1)
  print("  After removeLast() (removed $lastItem): $numbers");

  // 2. High-Yield Functional Operations for DSA
  print("\n▶ 2. Functional Methods for Problem Solving:");

  // map: transform elements
  List<int> doubled = numbers.map((n) => n * 2).toList();
  print("  Doubled (map): $doubled");

  // where: filter elements
  List<int> evens = numbers.where((n) => n % 2 == 0).toList();
  print("  Evens (where): $evens");

  // reduce: cumulative aggregate
  int sum = numbers.reduce((acc, curr) => acc + curr);
  print("  Sum (reduce): $sum");

  // sublist: slicing
  List<int> slice = numbers.sublist(1, 3);
  print("  Slice (index 1 to 3 non-inclusive): $slice");

  // 3. Fixed-length vs Growable lists
  print("\n▶ 3. Performance Optimization (Fixed-size lists in DSA):");
  // Pre-allocating prevents repeated dynamic resizing
  List<int> frequencyArray = List.filled(26, 0); // 26 letters for anagram/character count
  frequencyArray['a'.codeUnitAt(0) - 'a'.codeUnitAt(0)]++;
  print("  Pre-allocated alphabet frequency array initialized in O(1)");

  // ---------------------------------------------------------------------------
  // 🧠 DAILY MENTAL MODEL:
  // ---------------------------------------------------------------------------
  print("\n" + "=" * 60);
  print("💡 DAILY MENTAL MODEL:");
  print("  • Need fast index access O(1)? ──> List");
  print("  • Inserting/Removing from the front often? ──> AVOID List, use Queue / Two Pointers!");
  print("=" * 60);
}
