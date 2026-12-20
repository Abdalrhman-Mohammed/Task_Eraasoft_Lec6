import 'dart:io';

void main() {
  // List<double> marks = [30.0, 60.0, 21.0, 80.0, 77.0, 90.0];
  List<double> marks = [];
  print('Enter student marks (type "done" to finish):');
  while (true) {
    stdout.write('Enter mark : ');
    String? input = stdin.readLineSync();
    if (input == null || input.trim().toLowerCase() == "done") break;
    double? mark = double.tryParse(input.trim());
    if (mark != null)
      marks.add(mark);
    else {
      print('Invalid input! Please enter a valid number or "done".');
    }
  }
  print("Marks : $marks");
  print('Average: ${calculateAverage(marks)}');
  print('Highest: ${getHighestMark(marks)}');
  print('Lowest: ${getLowestMark(marks)}');
  print('Passed (>= 50): ${countPassedStudents(marks)}');
  List<double> emptyMarks = [];
  print('Empty List Average: ${calculateAverage(emptyMarks)}');
  print('Highest: ${getHighestMark(emptyMarks)}');
  print('Lowest: ${getLowestMark(emptyMarks)}');
  print('Passed (>= 50): ${countPassedStudents(emptyMarks)}');
}

double calculateAverage(List<double> marks) {
  if (marks.isEmpty && marks < 0 && marks > 100) {
    return 0.0;
  }
  double sum = 0;
  for (final mark in marks) {
    sum += mark;
  }
  return sum / marks.length;
}

double getHighestMark(List<double> marks) {
  if (marks.isEmpty && marks < 0 && marks > 100) {
    return 0.0;
  }
  double Highest = marks[0];
  for (final mark in marks) {
    if (mark > Highest) Highest = mark;
  }
  return Highest;
}

double getLowestMark(List<double> marks) {
  if (marks.isEmpty && marks < 0 && marks > 100) {
    return 0.0;
  }
  double Lowest = marks[0];
  for (final mark in marks) {
    if (mark < Lowest) Lowest = mark;
  }
  return Lowest;
}

int countPassedStudents(List<double> marks, {double passMark = 50}) {
  if (marks.isEmpty && marks < 0 && marks > 100) {
    return 0;
  }
  int count = 0;
  for (final mark in marks) {
    if (mark >= passMark) count++;
  }
  return count;
}
