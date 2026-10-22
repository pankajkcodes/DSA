void main() {
  factorial(n) {
    int result = 1;

    while (n >= 1) {
      print("n: $n");

      result = n * result;
      print("result: $result");
      n = n - 1;
    }
    return result;
  }

  factorial(5);
}
