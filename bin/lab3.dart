import 'dart:io';

void main() {
  double grandTotal = 0;
  bool isFinished = false;

  while (!isFinished) {
    print('\n===== Welcome to My Restaurant =====');
    print('----------- Food Menu -----------');
    print('1. Coffee   - \$1.50');
    print('2. Noodles  - \$2.00');
    print('3. Rice     - \$2.50');
    print('4. Checkout');
    print('---------------------------------');

    stdout.write('Please select an item: ');
    int option = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    switch (option) {
      case 1:
      case 2:
      case 3:
        double itemPrice = 0;
        String itemName = '';

        if (option == 1) {
          itemName = 'Coffee';
          itemPrice = 1.50;
        } else if (option == 2) {
          itemName = 'Noodles';
          itemPrice = 2.00;
        } else {
          itemName = 'Rice';
          itemPrice = 2.50;
        }

        stdout.write('Enter quantity: ');

        int amount = 0;

        while (amount <= 0) {
          amount = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

          if (amount <= 0) {
            print('Please enter a valid quantity!');
            stdout.write('Enter quantity again: ');
          }
        }

        double itemTotal = itemPrice * amount;
        grandTotal += itemTotal;

        print(
          'You ordered $amount $itemName. Subtotal: \$${itemTotal.toStringAsFixed(2)}',
        );

        break;

      case 4:
        if (grandTotal == 0) {
          print('No items have been selected yet.');
        } else {
          print('\n========== Payment ==========');
          print('Your total amount is: \$${grandTotal.toStringAsFixed(2)}');

          stdout.write('Enter payment amount (\$): ');

          double payment =
              double.tryParse(stdin.readLineSync() ?? '') ?? 0;

          if (payment < grandTotal) {
            print('Insufficient payment! Please try again.');
          } else {
            double remainingMoney = payment - grandTotal;

            print('Your change is: \$${remainingMoney.toStringAsFixed(2)}');
            print('Payment successful!');
            print('Thank you for visiting our restaurant!');
            
            isFinished = true;
          }
        }
        break;

      default:
        print('Sorry, invalid selection. Please choose 1-4.');
    }
  }
}


