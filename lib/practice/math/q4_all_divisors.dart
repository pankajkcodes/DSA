void main() {
  getDivisors(int n) {
    // code here
    List<int> ans = [];

    for (int i = 1; i <= n; i++) {
      if (n % i == 0) {
        ans.add(i);
      }
    }
    print('Answer: $ans');
  }

  getDivisors(15);
  getDivisors(20);
  getDivisors(21191);
}
