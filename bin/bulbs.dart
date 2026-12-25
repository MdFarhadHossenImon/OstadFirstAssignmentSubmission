import 'dart:io';

import 'package:ostad_first_assignment/min_bulbs.dart';

void main() {
  final t = int.parse(stdin.readLineSync()!);
  final results = [
    for (int i = 0; i < t; i++) minBulbs(int.parse(stdin.readLineSync()!)),
  ];
  results.forEach(print);
}
