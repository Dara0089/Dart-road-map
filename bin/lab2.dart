
import 'dart:io';

void main() {
  double total = 0;
  bool paid = false;

  while (!paid) {
    print('\n===== Restaurant =====');
    print('-----Menu Option-----');
    print('1. Coffee   - \$1.50');
    print('2. Noodles  - \$2.00');
    print('3. Rice     - \$2.50');
    print('4. Pay');

    stdout.write('Choose: ');
    int choice = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    switch (choice) {
      case 1:
      case 2:
      case 3:
        double price = 0;
        String item = '';

        if (choice == 1) {
          item = 'Coffee';
          price = 1.50;
        } else if (choice == 2) {
          item = 'Noodles';
          price = 2.00;
        } else {
          item = 'Rice';
          price = 2.50;
        }

       stdout.write('How many? ');

int quantity = 0;

while (quantity <= 0) {
  quantity = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

  if (quantity <= 0) {
    print('Invalid amount. Try again.');
    stdout.write('How many? ');
  }
}

double subtotal = price * quantity;
total += subtotal;

print(
  'Added $quantity x $item. Total: \$${subtotal.toStringAsFixed(2)}',
);

break;

    case 4:
        if (total == 0) {
          print('Your order is empty');
        } else {
          print('Total to pay: \$${total.toStringAsFixed(2)}');

          stdout.write('Money given (\$): ');
          double money =
              double.tryParse(stdin.readLineSync() ?? '') ?? 0;

          if (money < total) {
            print('Not enough money. Order kept.');
          } else {
            double change = money - total;

            print('Change: \$${change.toStringAsFixed(2)}');
            print('Thank you');

            paid = true;
          }
        }
        break; 

      default:
        print('Invalid choice');
    }
  }
}
