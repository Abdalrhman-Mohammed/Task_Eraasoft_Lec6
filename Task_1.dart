import 'dart:io';

void main() {
  stdout.write('Enter your name: ');
  final name = stdin.readLineSync();

  stdout.write('Enter your age: ');
  final age = int.tryParse(stdin.readLineSync() ?? '');

  if (name != null && age != null && name.isNotEmpty) {
    printWelcome(name, age);
    print('Is adult? ${isAdult(age)}');
  } else {
    print('Please enter a valid name and age.');
  }
}

void printWelcome(String name, int age) {
  print('Welcome, $name! You are $age years old.');

}

bool isAdult(int age) {
  return age >= 18;
}
