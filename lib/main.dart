import 'dart:async';

void main() async {
  // --- Exercise 1: Variables & Data Types ---
  print("--- Exercise 1 ---");
  int age = 20;
  double score = 8.5;
  String name = "Nam";
  bool isStudent = true;
  print("Name: $name, Age: $age, Score: $score, Student: $isStudent");

  // --- Exercise 2: Collections & Operators ---
  print("\n--- Exercise 2 ---");
  List<int> numbers = [1, 2, 3];
  numbers.add(4);

  Set<int> uniqueSet = {1, 2, 2};
  Map<String, int> grades = {"Math": 9, "English": 8};

  int sum = 10 + 5;
  bool isGreater = (10 > 5);
  print("List: $numbers, Sum: $sum, Check: $isGreater");

  // --- Exercise 3: Control Flow & Functions ---
  print("\n--- Exercise 3 ---");
  // If-else
  if (score >= 5) {
    print("Result: Passed");
  } else {
    print("Result: Failed");
  }

  // Switch-case (Added to meet requirements)
  String gradeLevel = "A";
  switch (gradeLevel) {
    case "A":
      print("Excellent!");
      break;
    default:
      print("Good luck!");
  }

  // For loop
  for (int i = 1; i <= 3; i++) {
    print("Loop count: $i");
  }

  // Arrow Function
  int doubleValue(int x) => x * 2;
  print("Double of 5 is: ${doubleValue(5)}");

  // --- Exercise 4: Object-Oriented Programming (OOP) ---
  print("\n--- Exercise 4 ---");

  Car car1 = Car("Toyota"); // Using normal constructor
  car1.drive();

  Car car2 = Car.named("Honda"); // Using named constructor
  car2.drive();

  ElectricCar car3 = ElectricCar("Tesla", 100); // Inheritance & Override
  car3.drive();

  // --- Exercise 5: Async & Null Safety ---
  print("\n--- Exercise 5 ---");

  // Null safety
  String? nullableName;
  print(nullableName ?? "Default Name");

  // Async/Await
  print("Loading data...");
  String result = await fetchData();
  print(result);

  // Stream
  print("Stream counting:");
  await for (int s in countNumbers()) {
    print(s);
  }
}

// --- Supporting Classes and Functions ---

class Car {
  String brand;

  // Standard constructor
  Car(this.brand);

  // Named constructor (Added to meet requirements)
  Car.named(this.brand);

  void drive() {
    print("The $brand car is driving...");
  }
}

class ElectricCar extends Car {
  int battery;
  ElectricCar(String brand, this.battery) : super(brand);

  @override
  void drive() {
    print("The $brand electric car is driving with $battery% battery.");
  }
}

Future<String> fetchData() async {
  return Future.delayed(Duration(seconds: 1), () => "Data Loaded!");
}

Stream<int> countNumbers() async* {
  for (int i = 1; i <= 3; i++) {
    yield i;
  }
}