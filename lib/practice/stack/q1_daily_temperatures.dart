/*
  Problem: Daily Temperatures (LeetCode 739)
  Pattern: Monotonic Decreasing Stack
  Brute Force: O(n^2) time, O(1) extra space (nested loop)
  Optimal:     O(n) time, O(n) space (monotonic stack storing indices)
  Key Trick:   Keep indices of unresolved days on stack; when temp[i] > temp[stack.last], pop and set `i - prevIdx`.
*/

/// Brute Force: For each day, scan forward until a warmer day is found.
List<int> dailyTemperaturesBrute(List<int> temperatures) {
  final List<int> ans = List.filled(temperatures.length, 0);

  for (int i = 0; i < temperatures.length; i++) {
    for (int j = i + 1; j < temperatures.length; j++) {
      if (temperatures[j] > temperatures[i]) {
        ans[i] = j - i;
        break;
      }
    }
  }

  return ans;
}

/// Optimal: Monotonic decreasing stack of indices for O(n) single pass.
List<int> dailyTemperaturesOptimal(List<int> temperatures) {
  final List<int> ans = List.filled(temperatures.length, 0);
  final List<int> stack = []; // stores indices with decreasing temperatures

  for (int i = 0; i < temperatures.length; i++) {
    while (stack.isNotEmpty && temperatures[i] > temperatures[stack.last]) {
      final int prevIndex = stack.removeLast();
      ans[prevIndex] = i - prevIndex;
    }
    stack.add(i);
  }

  return ans;
}

void main() {
  final temperatures1 = [73, 74, 75, 71, 69, 72, 76, 73];
  final temperatures2 = [30, 40, 50, 60];
  final temperatures3 = [30, 60, 90];

  print('Brute   : ${dailyTemperaturesBrute(temperatures1)}');
  print('Optimal1: ${dailyTemperaturesOptimal(temperatures1)}');
  print('Optimal2: ${dailyTemperaturesOptimal(temperatures2)}');
  print('Optimal3: ${dailyTemperaturesOptimal(temperatures3)}');
}
