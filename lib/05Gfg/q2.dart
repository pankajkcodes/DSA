/*
    First Occurrence in Sorted

    Given a sorted array arr[] and an integer k, find the position(0-based indexing) at which k is present in
    the array using binary search. If k doesn't exist in arr[] return -1.

    Note: If multiple occurrences are there, please return the smallest index.

    Examples: Input: arr[] = [1, 2, 3, 4, 5], k = 4, Output: 3
    Explanation: 4 appears at index 3.

    Input: arr[] = [11, 22, 33, 44, 55], k = 445, Output: -1
    Explanation: 445 is not present.

    Input: arr[] = [1, 1, 1, 1, 2], k = 1, Output: 0
    Explanation: 1 appears at index 0.
 */

void main() {
  firstSearch(List<int> arr, int k) {
    int leftIndex = 0;
    int rightIndex = arr.length - 1;

    while (leftIndex <= rightIndex) {
      int middleIndex = (leftIndex + rightIndex) ~/ 2;

      if (arr[middleIndex] == k) {
        return middleIndex;
      } else if (k > arr[middleIndex]) {
        // MOVE RIGHT
        leftIndex = middleIndex + 1;
        print("leftIndex-> $leftIndex");
      } else {
        // MOVE LEFT
        rightIndex = middleIndex - 1;
      }
    }

    return -1; // Not found
  }

  List<int> arr = [1, 2, 3, 4, 5];
  int k = 4;
  print("Output: ${firstSearch(arr, k)}");
}
