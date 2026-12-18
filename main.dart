import 'dart:io';
import 'dart:math';

void main() {
  stdout.write('Enter first number:');
  final fNumber = int.tryParse(stdin.readLineSync()??'');
  stdout.write('Enter secend number:');
  final lNumber = int.tryParse(stdin.readLineSync() ?? '');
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
