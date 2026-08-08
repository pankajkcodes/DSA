void main() {
  maximumFrequency(s) {
    Map freq = {};

    for (String word in s.split(' ')) {
      if (freq.containsKey(word)) {
        freq[word] = freq[word] + 1;
      } else {
        freq[word] = 1;
      }
    }
    int most = 1;
    freq.forEach((e, v) {
      if (v > most) {
        most = v;
      }
    });

    return most;
  }

  String s = "the devil in the sky";
  // Output: "the 2"

  print("Output: ${maximumFrequency(s)}");
}
