# 🧠 DSA Master Dashboard: Daily Visual Revision & Cheat Sheet

A visual, high-yield reference designed for **daily 10-minute revision** before coding sessions and interviews.

---

## 🚦 Problem-Solving Decision Tree

Use this mental flowchart whenever you read a new problem to immediately identify the optimal algorithm:

```text
Read Constraints & Problem Statement
│
├── Is it SORTED or MONOTONIC?
│   ├── Target / Boundary / Min-Max ──> Binary Search        O(log n)
│   └── Pair Sum / 2 Elements       ──> Two Pointers (L, R)  O(n)
│
├── Is it a CONTIGUOUS subarray or substring?
│   └── YES ──────────────────────────> Sliding Window       O(n)
│
├── Need fast lookup, frequency, or complement pairs?
│   └── YES ──────────────────────────> Hashing (Set / Map)  O(1) avg
│
├── Looking for NEXT greater or smaller element?
│   └── YES ──────────────────────────> Monotonic Stack      O(n)
│
└── Otherwise
    └── Sort first (O(n log n)) ──────> Unlocks Binary Search / Two Pointers
```

---

## ⚡ 30-Second Pattern Quick Reference

| Pattern | Weight | Trigger Words in Questions | Visual Mental Model | Time / Space |
| :--- | :---: | :--- | :--- | :---: |
| **[01_hashing.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/algorithms/01_hashing.dart)** | **50%** | `"Find if exists"`, `"Count frequency"`, `"Check duplicate"`, `"Two Sum"` | `Key ──> [Hash Code] ──> Value` | `O(n)` / `O(n)` |
| **[02_sliding_window.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/algorithms/02_sliding_window.dart)** | **20%** | `"Contiguous subarray"`, `"Window of size K"`, `"Longest substring"` | `[ L ─── Window ─── R ] ──>` | `O(n)` / `O(1)` |
| **[03_two_pointer.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/algorithms/03_two_pointer.dart)** | **10%** | `"Sorted pair sum"`, `"Palindrome"`, `"In-place remove"`, `"Container"` | `L ───>             <─── R` | `O(n)` / `O(1)` |
| **[04_binary_search.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/algorithms/04_binary_search.dart)** | **15%** | `"Sorted array"`, `"Search insert"`, `"Find peak"`, `"Min capacity"` | `[  Discard  |  MID  |  Keep  ]` | `O(log n)` / `O(1)` |
| **[05_sorting.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/algorithms/05_sorting.dart)** | **5%** | `"Order elements"`, `"Merge intervals"`, `"Divide & conquer"` | `Divide ──> Sort ──> Merge` | `O(n log n)` / `O(1)` |

---

## ⏱️ Constraints vs. Maximum Allowed Time Complexity

Before writing any code, look at `N` in the problem description:

```
N <= 20       ───> O(2^N) or O(N!)     (Recursion / Backtracking)
N <= 500      ───> O(N³) or O(N²)      (Nested loops / Floyd-Warshall)
N <= 5,000    ───> O(N²)               (Two nested loops)
N <= 100,000  ───> O(N log N) or O(N)  (Sorting, Binary Search, Sliding Window, Hashing)
N <= 10^9     ───> O(log N) or O(1)    (Binary Search on Answer, Math formula)
```

> **💡 Competitive Programming Rule of Thumb:**  
> Modern CPUs execute roughly `~10^8` operations per second.  
> If `N = 10^5`, an `O(N²)` algorithm does `10^10` operations → **Time Limit Exceeded (TLE)**! You MUST use `O(N log N)` or `O(N)`.

---

## 🎨 Visual Pattern Breakdown

### 1. Sliding Window Mechanics
```
Array: [ 2,  1,  5,  1,  3,  2 ],  K = 3

Step 1: [ 2   1   5 ] 1   3   2   ──> Sum = 8
          L       R
Step 2:   2 [ 1   5   1 ] 3   2   ──> Slide: Drop 2, Add 1 ──> Sum = 7
              L       R
Step 3:   2   1 [ 5   1   3 ] 2   ──> Slide: Drop 1, Add 3 ──> Sum = 9 (MAX!)
                  L       R
```

### 2. Two Pointers Converging Mechanics
```
Sorted: [ 1,  2,  4,  6,  8,  11,  15 ], Target = 14

Step 1:   1   2   4   6   8   11   15  ──> 1 + 15 = 16 (> 14) ──> R moves left
          L                         R
Step 2:   1   2   4   6   8   11   15  ──> 1 + 11 = 12 (< 14) ──> L moves right
          L                   R
Step 3:   1   2   4   6   8   11   15  ──> 2 + 11 = 13 (< 14) ──> L moves right
              L               R
Step 4:   1   2   4   6   8   11   15  ──> 4 + 11 = 15 (> 14) ──> R moves left
                  L           R
Step 5:   1   2   4   6   8   11   15  ──> 6 + 8  = 14 (MATCH!) 🎯
                      L   R
```

### 3. Binary Search Halving Mechanics
```
Sorted: [ 10,  20,  30,  40,  50,  60,  70 ], Target = 60

Step 1:   10   20   30  [40]  50   60   70  ──> mid=40 < 60 ──> Discard left half
          L             MID             R
Step 2:   ──Discard──   [50   60   70]     ──> L = mid + 1
                         L    MID   R      ──> mid=60 == 60 ──> FOUND! 🎯
```

---

## 🏛️ Senior & Staff Engineer Deep-Dive (5+ YoE)
For Senior L5+, Technical Architects, and Staff candidates:
* **[Read the Senior Engineering Deep-Dive (SENIOR_DEEP_DIVE.md)](file:///E:/RSS%20Project%202026/DSA/lib/theory/SENIOR_DEEP_DIVE.md)**:
  * **Dart VM Mechanics**: Weak Generational GC (Young Scavenger with Cheney's copying vs Old Space), Pointer Compression, Inline Caching.
  * **Hardware Locality**: CPU 64-byte L1/L2 cache lines, Boxed `List<int>` vs Unboxed `TypedData` (`Int32List`/`Uint8List`), Compact `LinkedHashMap` open-addressing memory layout.
  * **Concurrency & IPC**: Persistent Worker Isolates, Zero-Copy buffer transfer via `TransferableTypedData`, Dart FFI vs System Process IPC.
  * **Bitwise & Asymptotics**: Bitwise DSA tricks, branch prediction, and asymptotic scaling thresholds (`10^7` ops/sec).

---

## 🗂️ Module Directory Links

* **Algorithms & Patterns**:
  * [01_hashing.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/algorithms/01_hashing.dart) — O(1) Fast lookup & frequency counting.
  * [02_sliding_window.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/algorithms/02_sliding_window.dart) — Contiguous range optimization.
  * [03_two_pointer.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/algorithms/03_two_pointer.dart) — Converging & fast-slow pointer traversal.
  * [04_binary_search.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/algorithms/04_binary_search.dart) — Divide & conquer search on answers.
  * [05_sorting.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/algorithms/05_sorting.dart) — QuickSort, MergeSort & Native TimSort.
  * [06_monotonic_stack.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/algorithms/06_monotonic_stack.dart) — Next greater & next smaller element in `O(n)`.
* **Data Structures**:
  * [01_list.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/data_structures/01_list.dart) — Dynamic Array memory & amortized append.
  * [02_hash_map.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/data_structures/02_hash_map.dart) — Hash table collisions & compact bucket layout.
* **Fundamentals & Language**:
  * [01_dart_data_types.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/fundamentals/01_dart_data_types.dart) — Records, null safety & division operators.
  * [02_dart_oop_and_mixins.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/fundamentals/02_dart_oop_and_mixins.dart) — `extends` vs `implements` vs `with`, factory constructors & singletons.
  * [03_dart_event_loop_and_async.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/fundamentals/03_dart_event_loop_and_async.dart) — Microtask vs Event Queue priority, `sync*` vs `async*`.
  * [04_dart_error_handling.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/fundamentals/04_dart_error_handling.dart) — `Exception` vs `Error`, try/on/catch/rethrow/finally & Result pattern.
  * [05_dsa_roadmap.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/fundamentals/05_dsa_roadmap.dart) — Master preparation blueprint & Big-O constraints table.

---

### 💻 Fast Terminal Execution
Test and print the interactive walkthrough directly:
```bash
dart run lib/theory/algorithms/01_hashing.dart
dart run lib/theory/algorithms/02_sliding_window.dart
dart run lib/theory/algorithms/03_two_pointer.dart
dart run lib/theory/algorithms/04_binary_search.dart
dart run lib/theory/algorithms/05_sorting.dart
dart run lib/theory/algorithms/06_monotonic_stack.dart
```

---

## 🧩 6 Copy-Ready Dart Templates

### 1. Hashing — Complement & Frequency
```dart
// Complement lookup (Two Sum)
final seen = <int, int>{};
for (int i = 0; i < nums.length; i++) {
  final need = target - nums[i];
  if (seen.containsKey(need)) return [seen[need]!, i];
  seen[nums[i]] = i;
}

// Frequency counter
final freq = <String, int>{};
for (final x in items) {
  freq[x] = (freq[x] ?? 0) + 1;
}
```

### 2. Sliding Window — Variable Window
```dart
final window = <String, int>{};
int left = 0, best = 0;
for (int right = 0; right < s.length; right++) {
  final ch = s[right];
  if (window.containsKey(ch) && window[ch]! >= left) {
    left = window[ch]! + 1;
  }
  window[ch] = right;
  best = max(best, right - left + 1);
}
```

### 3. Two Pointers — Converging & Fast/Slow
```dart
// Converging (sorted / container)
int l = 0, r = nums.length - 1;
while (l < r) {
  final sum = nums[l] + nums[r];
  if (sum == target) return [l, r];
  if (sum < target) l++; else r--;
}

// Fast & Slow (in-place filter/dedup)
int slow = 0;
for (int fast = 0; fast < nums.length; fast++) {
  if (nums[fast] != 0) nums[slow++] = nums[fast];
}
```

### 4. Binary Search — Lower Bound & Answer Space
```dart
int l = 0, r = nums.length - 1, ans = nums.length;
while (l <= r) {
  final mid = l + (r - l) ~/ 2;
  if (nums[mid] >= target) {
    ans = mid;
    r = mid - 1;
  } else {
    l = mid + 1;
  }
}
```
* **Binary Search on Answer:** Set `low = minPossible`, `high = maxPossible`. If `isValid(mid)` is true, save `ans = mid` and shrink (`high = mid - 1` for min, `low = mid + 1` for max).

### 5. Monotonic Stack — Next Greater / Smaller
```dart
final ans = List.filled(nums.length, 0);
final stack = <int>[];
for (int i = 0; i < nums.length; i++) {
  while (stack.isNotEmpty && nums[i] > nums[stack.last]) {
    final prev = stack.removeLast();
    ans[prev] = i - prev;
  }
  stack.add(i);
}
```

### 6. Sorting — Custom Comparator
```dart
items.sort((a, b) => a.compareTo(b));
intervals.sort((a, b) => a[0].compareTo(b[0]));
```

---

## ⚠️ Dart DSA Traps & 5-Second Edge-Case Checklist

* **Integer division:** Always use `~/` (`(l + r) ~/ 2`), never `/`.
* **Never shift from front in a loop:** `list.insert(0, x)` / `list.removeAt(0)` is `O(n)`. Use `Queue` or two pointers.
* **`{}` vs `HashMap()`:** `{}` is a `LinkedHashMap` (insertion-ordered); `HashMap()` is faster when order doesn't matter.
* **`Set.add(x)`:** Returns `bool` (`false` if already present).
* **Event Loop priority:** Synchronous → **Microtasks** (`Future.microtask`) → **Event Queue** (`Future`, `Timer`).

**Before submitting, check:**
1. Empty input (`[]`, `""`) or single element (`[x]`)?
2. All elements identical (`[5, 5, 5]`) or already/reverse sorted?
3. Negative numbers or `0`?
4. Target not found (`-1` / `[-1, -1]`)?
