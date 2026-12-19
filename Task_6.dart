import 'dart:io';

void main() {
  // student student1 = student('abdo', 20, 'A+');
  // print('${student1.name} ${student1.age} ${student1.grade}');
  print('Enter student details (type "done" as name to finish):');
  List<Student> students = [];
  while (true) {
    stdout.write('Enter name : ');
    String? inName = stdin.readLineSync();
    if (inName == null || inName.trim().toLowerCase() == 'done') break;
    stdout.write('Enter age : ');
    int? inAge = int.tryParse(stdin.readLineSync() ?? '');
    stdout.write('Enter grade : ');
    String? inGrade = stdin.readLineSync();
    if (inName.trim().isNotEmpty &&
        inAge != null &&
        inGrade != null &&
        inGrade.trim().isNotEmpty) {
      students.add(Student(inName.trim(), inAge, inGrade.trim()));
    } else {
      print('Invalid input! Student was not added.\n');
    }
  }
  for (final student in students) {
    print(
      'Name: ${student.name}, Age: ${student.age}, Grade: ${student.grade}',
    );
  }
}

class Student {
  String name;
  int age;
  String grade;

  Student(this.name, this.age, this.grade);
}
