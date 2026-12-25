import 'dart:math';

/// Returns the smallest n for which exactly [k] bulbs stay on.
int minBulbs(int k) {
  int low = k, high = 2 * k;
  while (low < high) {
    int mid = (low + high) ~/ 2;
    int onBulbs = mid - sqrt(mid).toInt();
    if (onBulbs < k) {
      low = mid + 1;
    } else {
      high = mid;
    }
  }
  return low;
}
