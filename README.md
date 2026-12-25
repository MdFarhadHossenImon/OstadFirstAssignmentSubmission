<div align="center">

# 🎯 Ostad First Assignment Submission

**My first Dart assignment for the Ostad Flutter course: object-oriented programming with a `Car` class, plus a Codeforces problem solved in Dart.**

![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)
![OOP](https://img.shields.io/badge/Concept-OOP-FF7043)
![Codeforces](https://img.shields.io/badge/Codeforces-Div.%202-1F8ACB?logo=codeforces&logoColor=white)
![Ostad](https://img.shields.io/badge/Course-Ostad%20Flutter-00B894)

### 🚀 [Open the live demo](https://mdfarhadhossenimon.netlify.app/dart-assignment/)

</div>

---

## 📚 What's Inside

| # | Task | File(s) | Concepts |
|---|---|---|---|
| 1 | 🚗 **Car Details** | `lib/car.dart`, `lib/car_details.dart`, `bin/car_details.dart` | Classes, constructors, static members, methods |
| 2 | 💡 **Codeforces: minimum bulbs** | `lib/min_bulbs.dart`, `bin/bulbs.dart` | Binary search, math, standard input |

---

## 🚗 Task 1: Car Details (OOP)

A `Car` class that models a vehicle and keeps count of how many cars were created.

**Class design**

| Member | Type | Purpose |
|---|---|---|
| `brand`, `model` | `String` | Car identity |
| `year` | `int` | Manufacturing year |
| `milesDriven` | `double` | Odometer |
| `numberOfCars` | `static int` | Counts every `Car` object created |
| `drive(miles)` | method | Adds miles to the odometer |
| `getAge()` | method | `currentYear - year` |
| `getBrand()`, `getModel()`, `getYear()`, `getMilesDriven()` | getters | Read the fields |

**What `main()` does**

1. Creates three cars: Toyota Camry (2010), Honda Civic (2015) and Ford Mustang (2018)
2. Drives each one some miles
3. Prints each car's details and age
4. Prints the total number of `Car` objects

**Sample output** (age depends on the current year)

```text
Car 1: Toyota, Camry, 2010, 50150.0 miles, Age: 16 years
Car 2: Honda, Civic, 2015, 30200.0 miles, Age: 11 years
Car 3: Ford, Mustang, 2018, 15100.0 miles, Age: 8 years
Total number of Car objects created: 3
```

**Run it**

```bash
dart pub get
dart run bin/car_details.dart
```

---

## 💡 Task 2: Codeforces Div. 2 Problem

Given `k`, find the smallest `n` such that exactly `k` bulbs stay **on**. A bulb ends up **off** only if its number is a perfect square, so the number of bulbs that stay on is:

$$\text{on}(n) = n - \lfloor\sqrt{n}\rfloor$$

The solution uses **binary search** on `n` in the range `[k, 2k]` to find the smallest `n` where `on(n) ≥ k`.

```dart
int minBulbs(int k) {
  int low = k, high = 2 * k;
  while (low < high) {
    int mid = (low + high) ~/ 2;
    int onBulbs = mid - sqrt(mid).toInt();
    if (onBulbs < k) low = mid + 1; else high = mid;
  }
  return low;
}
```

**Run it**

```bash
dart run bin/bulbs.dart
# input
3
1
3
8
# output
2
5
11
```

⏱️ **Complexity:** `O(log k)` per test case.

---

The web page in `web/` shows both tasks. The first versions I submitted are still in `.idea/CarDetails` and `CodeForcesContestDiv2P.2`.

## 🛠️ Requirements

- [Dart SDK](https://dart.dev/get-dart) (or the Flutter SDK, which includes Dart)

## 👨‍💻 Author

**Md Farhad Hossen Imon**: [GitHub](https://github.com/MdFarhadHossenImon) · [LinkedIn](https://www.linkedin.com/in/md-farhad-hossen-imon-403a25259/)

<div align="center">

⭐ Learning in public, one assignment at a time!

</div>
