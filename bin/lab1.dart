
import 'dart:io';

void main() {
  const int passingScore = 50;
  final DateTime checkedAt = DateTime.now();

  stdout.write('Enter student name: ');
  String name = stdin.readLineSync()!;

  stdout.write('Enter Math score: ');
  var math = int.parse(stdin.readLineSync()!);

  stdout.write('Enter Physic score: ');
  var physic = int.parse(stdin.readLineSync()!);

  stdout.write('Enter Chemistry score: ');
  var chemistry = int.parse(stdin.readLineSync()!);
  
  stdout.write('Enter English score: ');
  var english = int.parse(stdin.readLineSync()!);

  int totalScore = math + physic + chemistry + english;
  double average = totalScore / 4;

  String status = average >= passingScore ? 'Passed' : 'Failed';

  print('\n--- Student Score Report ---');
  print('\nChecked at: $checkedAt');
  print('Name: $name');
  print('Total Score: $totalScore ');
  print('Average: ${average.toStringAsFixed(1)}');
  print('Status: $status');
}