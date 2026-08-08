/*
     Reverse Words

     Given a string s, reverse the string without reversing its individual words. Words are separated by dots(.).

     Note: The string may contain leading or trailing dots(.) or multiple dots(.) between two words. The returned
     string should only have a single dot(.) separating the words, and no extra dots should be included.

     Examples : Input: s = "i.like.this.program.very.much", Output: "much.very.program.this.like.i"
     Explanation: The words in the input string are reversed while maintaining the dots as separators,
     resulting in "much.very.program.this.like.i".

     Input: s = "..geeks..for.geeks.", Output: "geeks.for.geeks"
     Explanation: After removing extra dots and reversing the whole string,
     the input string becomes "geeks.for.geeks".

     Input: s = "..home.....", Output: "home"
     Explanation: The input string contains only one word with extra dots around it. After removing the
     extra dots, the output is "home".

 */

void main() {
  reverseWords(String s) {
    // split with .
    List<String> words = s.split(".");

    // remove spaces
    words = words.where((w) => w.isNotEmpty).toList();
    print("word: $words");

    // reverse array
    words = words.reversed.toList();

    String ans = words.join(".").toString();

    return ans;
  }

  // String s = "i.like.this.program.very.much";
  // String s = "..geeks..for.geeks.";
  String s = "..home.....";
  print("Output: ${reverseWords(s)}");

  reverseArray(List<int> arr) {
    int left = 0;
    int right = arr.length - 1;

    while (left < right) {
      int temp = arr[left];
      arr[left] = arr[right];
      arr[right] = temp;

      left++;
      right--;
    }
    return arr;
  }

  List<int> arr= [1, 4, 3, 2, 6, 5];

  print("Output: ${reverseArray(arr)}");
}
