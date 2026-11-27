/*
  Problem: Capacity To Ship Packages Within D Days (LeetCode 1011)
  Pattern: Binary Search on Answer Space
  Brute Force: O(n * sum(weights)) time, O(1) space (try every capacity from max(weights) to sum(weights))
  Optimal:     O(n * log(sum(weights))) time, O(1) space (binary search on capacity)
  Key Trick:   Answer lies in [max(weights), sum(weights)]. If capacity `mid` ships in <= d days, try smaller.
*/

int _daysNeeded(List<int> weights, int capacity) {
  int days = 1;
  int currentLoad = 0;

  for (final w in weights) {
    if (currentLoad + w > capacity) {
      days++;
      currentLoad = w;
    } else {
      currentLoad += w;
    }
  }
  return days;
}

/// Brute Force: Linearly test capacities from maxWeight up to totalWeight.
int shipWithinDaysBrute(List<int> weights, int d) {
  int maxWeight = 0;
  int totalWeight = 0;
  for (final w in weights) {
    if (w > maxWeight) maxWeight = w;
    totalWeight += w;
  }

  for (int cap = maxWeight; cap <= totalWeight; cap++) {
    if (_daysNeeded(weights, cap) <= d) return cap;
  }
  return totalWeight;
}

/// Optimal: Binary search on the monotonic capacity range [maxWeight, totalWeight].
int shipWithinDaysOptimal(List<int> weights, int d) {
  int low = 0;
  int high = 0;
  for (final w in weights) {
    if (w > low) low = w;
    high += w;
  }

  int ans = high;
  while (low <= high) {
    final int mid = low + (high - low) ~/ 2;
    if (_daysNeeded(weights, mid) <= d) {
      ans = mid;
      high = mid - 1;
    } else {
      low = mid + 1;
    }
  }
  return ans;
}

void main() {
  final weights1 = [5, 4, 5, 2, 3, 4, 5, 6];
  final weights2 = [1, 2, 3, 4, 5];

  print('Brute   (d=5): ${shipWithinDaysBrute(weights1, 5)}');
  print('Optimal (d=5): ${shipWithinDaysOptimal(weights1, 5)}');
  print('Optimal (d=2): ${shipWithinDaysOptimal(weights2, 2)}');
}
