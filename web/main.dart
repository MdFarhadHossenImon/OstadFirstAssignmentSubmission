import 'package:ostad_first_assignment/car_details.dart';
import 'package:ostad_first_assignment/min_bulbs.dart';
import 'package:web/web.dart';

/// JavaScript numbers stay exact well past this value.
const maxK = 1000000000000000;

void main() {
  document.querySelector('#cars')!.textContent = carDetails().join('\n');

  final input = document.querySelector('#k') as HTMLInputElement;
  final output = document.querySelector('#answer')!;

  void solve() {
    final k = int.tryParse(input.value.trim());
    output.textContent = k == null || k < 1 || k > maxK
        ? 'Enter a whole number from 1 to $maxK.'
        : 'Smallest n: ${minBulbs(k)}';
  }

  input.onInput.listen((_) => solve());
  solve();
}
