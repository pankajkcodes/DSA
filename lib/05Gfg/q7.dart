/*
    Number of Occurrence
    Given a sorted array arr[] and a number target, find the number of occurrences of target in given array.

    Examples: Input: arr[] = [1, 1, 2, 2, 2, 2, 3], target = 2,  Output: 4
    Explanation: target = 2 occurs 4 times in the given array so the output is 4.

    Input: arr[] = [1, 1, 2, 2, 2, 2, 3], target = 4, Output: 0
    Explanation: target = 4 is not present in the given array so the output is 0.

    Input: arr[] = [8, 9, 10, 12, 12, 12], target = 12, Output: 3
    Explanation: target = 12 occurs 3 times in the given array so the output is 3.

 */

void main() {
  // Brute force
  /*  countFreq(List<int> arr, int target) {
    */ /*  int firstOccurrence = -1;
    int lastOccurrence = -1;

    for (int i = 0; i < arr.length; i++) {
      if (arr[i] == target && firstOccurrence == -1) {
        firstOccurrence = i;
      }
      if (arr[i] == target) {
        lastOccurrence = i;
      }
    }

    int ans = (lastOccurrence - firstOccurrence) + 1;*/ /*

    int ans = 0;

    for (int i = 0; i < arr.length; i++) {
      if (arr[i] == target) {
        ans++;
      }
    }

    return ans;
  }*/

  // Optimised Approach
  countFreq(List<int> arr, int target) {
    // int get first occurrence
    int firstOccurrence(List<int> arr, int target) {
      int first = -1;

      int leftIndex = 0;
      int rightIndex = arr.length - 1;

      while (leftIndex <= rightIndex) {
        int middleIndex = (leftIndex + rightIndex) ~/ 2;

        print("Condition: ${arr[middleIndex] == target}");

        if(arr[middleIndex] == target){
          first = middleIndex;
          // now move left
          rightIndex= middleIndex-1;
        }else if (arr[middleIndex]<target){
          // Move right
          leftIndex = middleIndex+1;
        }else{
          rightIndex= middleIndex-1;
        }


      }

      return first;
    }

    // int get first occurrence
    int lastOccurrence(List<int> arr, int target) {
      int last = -1;

      int leftIndex = 0;
      int rightIndex = arr.length - 1;

      while (leftIndex <= rightIndex) {
        int middleIndex = (leftIndex + rightIndex) ~/ 2;

        print("Condition: ${arr[middleIndex] == target}");

        if(arr[middleIndex] == target){
          last = middleIndex;
          // now move right
          leftIndex= middleIndex+1;
        }else if (arr[middleIndex]>target){
          // Move left
          rightIndex = middleIndex-1;
        }else{
          leftIndex= middleIndex+1;
        }


      }

      return last;
    }


    print("First Occurrence : ${firstOccurrence(arr, target)}");
    print("Last Occurrence : ${lastOccurrence(arr, target)}");

    int ans = (lastOccurrence(arr, target) - firstOccurrence(arr, target)) + 1;

    return ans;

  }
  // List<int> arr = [1, 1, 2, 2, 2, 2, 3]; int target = 2; //   Output: 4

  // List<int> arr = [1, 1, 2, 2, 2, 2, 3]; int target = 4;// Output: 0

  List<int> arr = [8, 9, 10, 12, 12, 12];
  int target = 12; // Output: 3

  print("Output: ${countFreq(arr, target)}");
}
