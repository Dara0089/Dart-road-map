import 'dart:io';

void main() {
  List<String> rows = ['A', 'B', 'C', 'D', 'E', 'F'];
  Map<String, bool> seats = {};

  for (String row in rows) {
    for (int col = 1; col <= 6; col++) {
      seats['$row$col'] = false;
    }
  }

  while (true) {
    print('\n===== Cinema =====');
    print('1. Show seats');
    print('2. Book seat');
    print('3. Cancel booking');
    print('4. Show summary');
    print('5. Exit');
    stdout.write('Choose option: ');
    String? choice = stdin.readLineSync()?.trim();

    switch (choice) {
      case '1':
        showSeats(rows, seats);
        break;
      case '2':
        bookSeat(seats);
        break;
      case '3':
        cancelBooking(seats);
        break;
      case '4':
        showSummary(seats);
        break;
      case '5':
        print('Goodbye!');
        return;
      default:
        print('Invalid option');
    }
  }
}

void showSeats(List<String> rows, Map<String, bool> seats) {
  print('\n      SCREEN');
  print('   1  2  3  4  5  6');
  for (String row in rows) {
    String line = '$row ';
    for (int col = 1; col <= 6; col++) {
      String seatId = '$row$col';
      line += seats[seatId] == true ? '[X]' : '[ ]';
    }
    print(line);
  }
}

void bookSeat(Map<String, bool> seats) {
  stdout.write('Enter seat to book: ');
  String input = (stdin.readLineSync() ?? '').trim().toUpperCase();

  if (!seats.containsKey(input)) {
    print('Invalid seat');
  } else if (seats[input] == true) {
    print('$input is already booked');
  } else {
    seats[input] = true;
    print('Booked: $input');
  }
}

void cancelBooking(Map<String, bool> seats) {
  stdout.write('Enter seat to cancel: ');
  String input = (stdin.readLineSync() ?? '').trim().toUpperCase();

  if (!seats.containsKey(input)) {
    print('Invalid seat');
  } else if (seats[input] == false) {
    print('$input is not booked');
  } else {
    seats[input] = false;
    print('Cancelled: $input');
  }
}

void showSummary(Map<String, bool> seats) {
  int bookedCount = 0;
  int freeCount = 0;
  List<String> bookedSeats = [];

  for (var entry in seats.entries) {
    if (entry.value) {
      bookedCount++;
      bookedSeats.add(entry.key);
    } else {
      freeCount++;
    }
  }

  print('\nBooked: $bookedCount');
  print('Free: $freeCount');
  print('Booked seats: $bookedSeats');
}