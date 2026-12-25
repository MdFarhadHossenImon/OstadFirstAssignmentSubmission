import 'car.dart';

/// Creates three cars, drives them, and returns one line about each.
List<String> carDetails() {
  Car.numberOfCars = 0;
  final cars = [
    Car('Toyota', 'Camry', 2010, 50000)..drive(150),
    Car('Honda', 'Civic', 2015, 30000)..drive(200),
    Car('Ford', 'Mustang', 2018, 15000)..drive(100),
  ];

  return [
    for (final (index, car) in cars.indexed)
      'Car ${index + 1}: ${car.getBrand()}, ${car.getModel()}, '
          '${car.getYear()}, ${car.getMilesDriven().toStringAsFixed(1)} miles, '
          'Age: ${car.getAge()} years',
    'Total number of Car objects created: ${Car.numberOfCars}',
  ];
}
