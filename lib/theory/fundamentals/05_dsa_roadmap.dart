/*
  ==============================================================================
  📌 FUNDAMENTALS 2: MASTER DSA PROBLEM-SOLVING ROADMAP & DAILY CHECKLIST
  ==============================================================================

  🎨 VISUAL DECISION TREE (WHAT ALGORITHM TO USE WHEN):

                         [ READ PROBLEM STATEMENT ]
                                     │
                          Is data sorted/monotonic?
                                     │
                      ┌──────────────┴──────────────┐
                     YES                            NO
                      │                             │
           Looking for target/bound?     Contiguous subarray/substring?
                      │                             │
              ┌───────┴───────┐             ┌───────┴───────┐
             YES              NO           YES              NO
              │               │             │               │
      [BINARY SEARCH]   [TWO POINTERS]   [SLIDING        Need fast lookup
         O(log n)            O(n)         WINDOW]        or frequencies?
                                           O(n)             │
                                                    ┌───────┴───────┐
                                                   YES              NO
                                                    │               │
                                               [HASHING]    Need next greater?
                                                 O(1)               │
                                                            ┌───────┴───────┐
                                                           YES              NO
                                                            │               │
                                                         [STACK]       [SORT FIRST]
                                                          O(n)          O(n log n)
*/

void main() {
  print("=" * 65);
  print("  🗺️ MASTER DSA PROBLEM-SOLVING ROADMAP & DECISION TREE");
  print("=" * 65);

  print("""
  🎨 VISUAL DECISION TREE:

                         [ READ PROBLEM STATEMENT ]
                                     │
                          Is data sorted/monotonic?
                                     │
                      ┌──────────────┴──────────────┐
                     YES                            NO
                      │                             │
           Looking for target/bound?     Contiguous subarray/substring?
                      │                             │
              ┌───────┴───────┐             ┌───────┴───────┐
             YES              NO           YES              NO
              │               │             │               │
      [BINARY SEARCH]   [TWO POINTERS]   [SLIDING        Need fast lookup
         O(log n)            O(n)         WINDOW]        or frequencies?
                                           O(n)             │
                                                    ┌───────┴───────┐
                                                   YES              NO
                                                    │               │
                                               [HASHING]    Need next greater?
                                                 O(1)               │
                                                            ┌───────┴───────┐
                                                           YES              NO
                                                            │               │
                                                         [STACK]       [SORT FIRST]
                                                          O(n)          O(n log n)
  """);

  print("─" * 65);
  print("⏱️ TIME COMPLEXITY LIMITS (1-Second CPU Budget ≈ 10^8 Operations):");
  print("  • N <= 20        ──> O(2^N) or O(N!) Recursion & Backtracking");
  print("  • N <= 5,000     ──> O(N²) Nested Loops");
  print("  • N <= 100,000   ──> O(N log N) / O(N) Sorting, Binary Search, Sliding Window");
  print("  • N <= 10^9      ──> O(log N) Binary Search or O(1) Math");

  print("\n" + "=" * 65);
  print("💡 DAILY 5-MINUTE CHECKLIST:");
  print("  [ ] 1. Identify input constraints (N) -> determines required Big-O.");
  print("  [ ] 2. Follow the Decision Tree above -> picks the algorithm.");
  print("  [ ] 3. Apply the universal template from `lib/theory/algorithms/`.");
  print("=" * 65);
}
