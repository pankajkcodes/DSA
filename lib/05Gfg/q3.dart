/*
    Count the Zeros
    Given an array arr of only 0's and 1's. The array is sorted in such a manner that all the 1's are placed first
    and then they are followed by all the 0's. Find the count of all the 0's.

    Examples: Input: arr[] = [1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0], Output: 3
    Explanation: There are 3 0's in the given array.

    Input: arr[] = [0, 0, 0, 0, 0], Output: 5
    Explanation: There are 5 0's in the array.

    Expected Complexities:
    Time Complexity: O(log n)
    Auxiliary Space: O(1)

 */

void main() {
  countZeroes(List<int> arr) {
    int leftIndex = 0;
    int rightIndex = arr.length - 1;
    int firstZeroIndex = -1;

    while (leftIndex <= rightIndex) {
      int midIndex = (leftIndex + rightIndex) ~/ 2;

      if (arr[midIndex] == 0) {
        firstZeroIndex = midIndex;
        // NOW SEARCH LEFT
        rightIndex = midIndex - 1;
      } else {
        // OR FIRST ZERO WILL IN RIGHT
        leftIndex = midIndex + 1;
      }
    }

    print("ARrr: ${arr.length} $firstZeroIndex");
    return firstZeroIndex == -1 ? 0 : arr.length - firstZeroIndex;
  }

  print("Output: ${countZeroes([1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0])}");
}
