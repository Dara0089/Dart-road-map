import 'dart:io';

void main() {
  // Menu Option
  // 1. View Grade
  // 2. Pay Semester Fee
  // 3. Exit

  const semesterFee = 390;

  print("Menu Option");
  print("1. View Grade");
  print("2. Pay Semester Fee");
  print("3. Exit");

  stdout.write("Enter your choice (1-3): ");
  int choice = int.parse(stdin.readLineSync()!);

  switch(choice) {
    case 1:
      stdout.write("Enter your score: ");
      int score = int.parse(stdin.readLineSync()!);
      if(score >= 90) {
        print("Grade A");
      }
      else if(score >= 80) {
        print("Grade B");
      }
      else if(score >= 70) {
        print("Grade C");
      }
      else if(score >= 60) {
        print("Grade D");
      }
      else if(score >= 50) {
        print("Grade E");
      }
      else {
        print("Grade F");
      }
      break;
    case 2:
      stdout.write("Enter amount to pay: ");
      double amount = double.parse(stdin.readLineSync()!);

      if(amount > 0) {
        if(amount >= semesterFee) {
          print("You can pay the semester fee.");
        }
        else {
          print("You cannot pay the semester fee.");
        }
      }
      else {
        print("Invalid amount.");
      }
      break;
    case 3:
      print("Goodbye World");
      break;
    default:
      print("Invalid choice");
  }
}