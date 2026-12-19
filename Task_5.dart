import 'dart:io';

void main() {
  // List<int> numbers = [20, 30, 50, 60];
  List<int> numbers = [];

  print('Invalid input! Please enter a valid number or "done".');
  while (true) {
    stdout.write('Enter number : ');
    String? input = stdin.readLineSync();
    if (input == null || input.trim().toLowerCase() == 'done') break;
    int? number = int.tryParse(input.trim());
    if (number != null) {
      numbers.add(number);
    } else {
      print('Invalid input! Please enter a valid number or "done".');
    }
  }
  print("Numbers : $numbers");
  print(processNumbers(numbers, squareNumber));
  print(processNumbers(numbers, doubleNumber));
}

// List<int> doubleNumber(List<int> numbers) {
//   List<int> result = [];
//   for (final number in numbers) {
//     result.add(number * 2);
//   }
//   return result;
// }
int doubleNumber(int number) {
  return number * 2;
}

int squareNumber(int number) => number * number;

List<int> processNumbers(List<int> numbers, int Function(int) action) {
  List<int> result = [];
  for (final number in numbers) {
    result.add(action(number));
  }
  return result;
}
