import 'dart:io';

void main() {
  final Map<String, int> menu = {
    'Koshary large': 40,
    'Rice pudding': 20,
    'Pepsi': 15,
    'Hummus extra': 5,
  };

  final List<String> orderedItems = [];
  int total = 0;

  for (final entry in menu.entries) {
    stdout.write('${entry.key} (${entry.value} EGP) - qty? ');
    final int quantity =
        int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    if (quantity > 0) {
      total += entry.value * quantity;
      orderedItems.add('${entry.key} x$quantity');
    }
  }

  if (total > 200) {
    total = (total * 0.90).round();
    print('10% discount applied.');
  }

  print('\n----- RECEIPT -----');
  print('Items: $orderedItems');
  print('Total: $total EGP');

  stdout.write('Paid: ');
  final int paid = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

  if (paid < total) {
    print('Not enough money. You still need ${total - paid} EGP.');
    return;
  }

  int change = paid - total;
  print('Paid: $paid -> Change: $change');

  final int notes50 = change ~/ 50;
  change %= 50;

  final int notes10 = change ~/ 10;
  change %= 10;

  final int notes5 = change ~/ 5;
  change %= 5;

  final int notes1 = change;

  print('Change in notes: 50 x $notes50, 10 x $notes10, '
      '5 x $notes5, 1 x $notes1');

  // Bonus: find the most expensive item that was ordered.
  String? mostExpensiveItem;
  int highestPrice = -1;

  for (final entry in menu.entries) {
    final bool wasOrdered =
        orderedItems.any((item) => item.startsWith('${entry.key} x'));

    if (wasOrdered && entry.value > highestPrice) {
      highestPrice = entry.value;
      mostExpensiveItem = entry.key;
    }
  }

  if (mostExpensiveItem != null) {
    print('Most expensive ordered item: $mostExpensiveItem '
        '($highestPrice EGP)');
  }
}
