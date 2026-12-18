import 'dart:io';
import 'dart:math';

void main() {
  stdout.write('Enter first number: ');
  final fNumber = double.tryParse(stdin.readLineSync() ?? '');

  stdout.write('Enter second number: ');
  final lNumber = double.tryParse(stdin.readLineSync() ?? '');

  if (fNumber == null || lNumber == null) {
    print('Please enter valid numbers.');
    return;
  }

  print('Addition: ${add(fNumber, lNumber)}');
  print('Subtraction: ${subtract(fNumber, lNumber)}');
  print('Multiplication: ${multiply(fNumber, lNumber)}');
  final quotient = divide(fNumber, lNumber);
  if (quotient != null) {
    print("Division : $quotient ");
  }
}

double add(double fNumber, double lNumber) {
  return fNumber + lNumber;
}

double subtract(double fNumber, double lNumber) {
  return fNumber - lNumber;
}

double multiply(double fNumber, double lNumber) {
  return fNumber * lNumber;
}

double? divide(double fNumber, double lNumber) {
  if (lNumber == 0) {
    print('Error: Cannot divide by zero.');
    return null;
  }
  return fNumber / lNumber;
}
