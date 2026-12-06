void main() {
  // Fixed code: semicolon added and loop starts at index 0.
  var prices = [50, 30, 20];
  var total = 0;

  for (int i = 0; i < prices.length; i++) {
    total += prices[i];
  }

  print('Total: $total'); // Total: 100

  // dynamic allows reassignment to a different type.
  dynamic count = 5;
  count = 'five';
  print(count);

  // A list with 3 elements has valid indexes 0, 1, and 2.
  print(prices[2]);

  String? coupon;

  // Null-aware access.
  print(coupon?.length);

  // Null-coalescing fallback.
  print(coupon ?? 'No coupon');

  double avg = total / prices.length;

  // Between 30 and 40 means both conditions must be true.
  if (avg > 30 && avg < 40) {
    print('medium price');
  }
}
