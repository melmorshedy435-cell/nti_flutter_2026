import 'dart:io';

double balance = 1000;
final List<String> history = [];

void deposit(double amount) {
  if (amount <= 0) {
    print('Invalid amount. Enter a positive amount.');
    return;
  }

  balance += amount;
  history.add('Deposited: $amount EGP');
  print('Deposit successful.');
}

bool withdraw(double amount) {
  if (amount <= 0) {
    print('Invalid amount.');
    return false;
  }

  if (amount > balance) {
    print('Insufficient balance.');
    return false;
  }

  balance -= amount;
  history.add('Withdrawn: $amount EGP');
  print('Withdrawal successful.');
  return true;
}

double fee(double amount) => amount * 0.01;

void transfer({
  required String toAccount,
  required double amount,
  String? note,
}) {
  if (amount <= 0) {
    print('Invalid amount.');
    return;
  }

  final double transferFee = fee(amount);
  final double total = amount + transferFee;

  if (total > balance) {
    print('Insufficient balance.');
    return;
  }

  balance -= total;
  history.add('Transferred $amount EGP to $toAccount '
      '(fee: $transferFee EGP)');

  print('Transfer successful.');
  print('Transfer fee: $transferFee EGP');

  if (note != null) {
    print('Note: $note');
  }
}

double? readAmount() {
  stdout.write('Amount: ');

  try {
    return double.parse(stdin.readLineSync() ?? '');
  } catch (e) {
    print('Invalid input. Please enter a number.');
    return null;
  }
}

void main() {
  int choice = -1;

  do {
    print('\n1) Deposit  2) Withdraw  3) Transfer  '
        '4) Balance  5) History  0) Exit');
    stdout.write('> ');

    choice = int.tryParse(stdin.readLineSync() ?? '') ?? -1;

    switch (choice) {
      case 1:
        final amount = readAmount();
        if (amount != null) deposit(amount);
        break;

      case 2:
        final amount = readAmount();
        if (amount != null) withdraw(amount);
        break;

      case 3:
        stdout.write('To account: ');
        final toAccount = stdin.readLineSync() ?? '';
        final amount = readAmount();

        if (amount != null) {
          transfer(
            toAccount: toAccount,
            amount: amount,
            note: 'Bank transfer',
          );
        }
        break;

      case 4:
        print('Current balance: $balance EGP');
        break;

      case 5:
        print('Transaction history:');
        if (history.isEmpty) {
          print('No transactions yet.');
        } else {
          for (final transaction in history) {
            print(transaction);
          }
        }
        break;

      case 0:
        print('Goodbye!');
        break;

      default:
        print('Invalid choice. Try again.');
    }
  } while (choice != 0);
}
