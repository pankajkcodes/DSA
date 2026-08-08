void main() {
  removeDuplicateFromArray() {
    List<int> arr = [1, 2, 3, 3];

    Map<int, int> freq = {};

    arr.forEach((v) {
      if (freq.containsKey(v)) {
        freq[v] = (freq[v]! + 1);
      } else {
        freq[v] = 1;
      }
    });

    return freq.keys.toList();
  }

  print("${removeDuplicateFromArray()}");
}
