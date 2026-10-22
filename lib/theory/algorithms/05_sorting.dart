/*
  ==============================================================================
  📌 MODULE 5: SORTING ALGORITHMS MATRIX & IMPLEMENTATIONS
  ==============================================================================

  ⚡ 30-SECOND DAILY REVISION CHEAT SHEET
  ------------------------------------------------------------------------------
  | Algorithm     | Best Time   | Average     | Worst Time  | Space   | Stable? | Notes / Usage              |
  | ------------- | ----------- | ----------- | ----------- | ------- | ------- | -------------------------- |
  | Bubble Sort   | O(n)        | O(n²)       | O(n²)       | O(1)    | Yes     | Educational only           |
  | Selection     | O(n²)       | O(n²)       | O(n²)       | O(1)    | No      | Minimum swaps              |
  | Insertion     | O(n)        | O(n²)       | O(n²)       | O(1)    | Yes     | Best for small / sorted    |
  | Merge Sort    | O(n log n)  | O(n log n)  | O(n log n)  | O(n)    | Yes     | Guaranteed O(n log n)      |
  | Quick Sort    | O(n log n)  | O(n log n)  | O(n²)       | O(log n)| No      | Fastest in-place average   |

  🎯 INDUSTRIAL TRUTH:
  In production Flutter / Dart apps, never write custom bubble/selection sort.
  Use Dart's built-in `list.sort()`, which uses an optimized Dual-Pivot Quicksort
  or TimSort hybrid under the hood.
*/

void main() {
  print("=" * 60);
  print("🚀 RUNNING SORTING THEORY EXAMPLES & IMPLEMENTATIONS");
  print("=" * 60);

  // ---------------------------------------------------------------------------
  // 1. MERGE SORT (Divide & Conquer - Guaranteed O(n log n), Stable)
  // ---------------------------------------------------------------------------
  print("\n▶ 1. Merge Sort Implementation (Divide & Conquer)");

  List<int> merge(List<int> left, List<int> right) {
    List<int> result = [];
    int i = 0, j = 0;

    while (i < left.length && j < right.length) {
      if (left[i] <= right[j]) {
        result.add(left[i++]);
      } else {
        result.add(right[j++]);
      }
    }
    result.addAll(left.sublist(i));
    result.addAll(right.sublist(j));
    return result;
  }

  List<int> mergeSort(List<int> list) {
    if (list.length <= 1) return list;
    int mid = list.length ~/ 2;
    List<int> left = mergeSort(list.sublist(0, mid));
    List<int> right = mergeSort(list.sublist(mid));
    return merge(left, right);
  }

  List<int> unsorted1 = [38, 27, 43, 3, 9, 82, 10];
  print("  Unsorted: $unsorted1");
  print("  Merge Sorted: ${mergeSort(unsorted1)}");

  // ---------------------------------------------------------------------------
  // 2. QUICK SORT (In-Place Partitioning - O(n log n) Average)
  // ---------------------------------------------------------------------------
  print("\n▶ 2. Quick Sort Implementation (In-Place)");

  void swap(List<int> arr, int i, int j) {
    int temp = arr[i];
    arr[i] = arr[j];
    arr[j] = temp;
  }

  int partition(List<int> arr, int low, int high) {
    int pivot = arr[high]; // choose last element as pivot
    int i = low - 1;

    for (int j = low; j < high; j++) {
      if (arr[j] < pivot) {
        i++;
        swap(arr, i, j);
      }
    }
    swap(arr, i + 1, high);
    return i + 1;
  }

  void quickSort(List<int> arr, int low, int high) {
    if (low < high) {
      int pi = partition(arr, low, high);
      quickSort(arr, low, pi - 1);
      quickSort(arr, pi + 1, high);
    }
  }

  List<int> unsorted2 = [10, 80, 30, 90, 40, 50, 70];
  print("  Unsorted: $unsorted2");
  quickSort(unsorted2, 0, unsorted2.length - 1);
  print("  Quick Sorted: $unsorted2");

  // ---------------------------------------------------------------------------
  // 3. DART BUILT-IN SORTING
  // ---------------------------------------------------------------------------
  print("\n▶ 3. Dart Native `sort()` (Dual-pivot Quicksort / TimSort)");
  List<String> names = ["Banana", "Apple", "Mango", "Cherry"];
  names.sort((a, b) => a.compareTo(b));
  print("  Native Sorted: $names");

  // ---------------------------------------------------------------------------
  // 🧠 DAILY MENTAL MODEL:
  // ---------------------------------------------------------------------------
  print("\n" + "=" * 60);
  print("💡 DAILY MENTAL MODEL:");
  print("  • Need guaranteed O(n log n) + stability? ──> Merge Sort");
  print("  • Need in-place O(1) extra space? ──> Quick Sort");
  print("  • Writing app code? ──> Always use list.sort()");
  print("=" * 60);
}
