/*
   Array Leaders

   You are given an array arr of positive integers. Your task is to find all the leaders in the array.
   An element is considered a leader if it is greater than or equal to all elements to its right.
   The rightmost element is always a leader.

   Examples: Input: arr = [16, 17, 4, 3, 5, 2], Output: [17, 5, 2]

   Explanation: Note that there is nothing greater on the right side of 17, 5 and, 2.

 */

void main() {
  // Brute force
  /*  leaders(List<int> arr) {
    List<int> ans = [];
    for (int i = 0; i < arr.length; i++) {
      int firstItem = arr[i];
      bool isLeader = true;

      for (int j = i + 1; j < arr.length; j++) {
        int rightItem = arr[j];
        if (rightItem > firstItem) {
          isLeader = false;
          break;
        }
        print("first: $firstItem, right: $rightItem, Condition: $isLeader");
      }
      if (isLeader) {
        ans.add(firstItem);
      }
    }
    return ans;
  }*/

  // Optimized
  leaders(List<int> arr) {
    List<int> ans = [];

    int rightMostItem = arr[arr.length - 1];

    ans.add(rightMostItem);

    /*
       Starts from the second-last element. Stops at index 0.
     */
    for (int i = arr.length - 2; i >= 0; i--) {
      print("currentItem: ${arr[i]}, rightItem: $rightMostItem");
      if (arr[i] >= rightMostItem) {
        rightMostItem = arr[i];
        ans.add(arr[i]);
      }
    }
    return ans.reversed.toList();
  }

  List<int> arr = [16, 17, 4, 3, 5, 2]; // Output: [17, 5, 2];
  print("Output: ${leaders(arr)}");
}
