import 'dart:io';

void main() {
  stdout.write("Enter the subtotal : ");
  final subtotal = double.tryParse(stdin.readLineSync() ?? '');
  stdout.write("Enter the discount : ");
  final discount = double.tryParse(stdin.readLineSync() ?? '');
  stdout.write("Enter the tax : ");
  final tax = double.tryParse(stdin.readLineSync() ?? '');
  if (subtotal == null || discount == null || tax == null) {
    print('Please enter valid numbers.');
    return;
  }

  print('Total 1: ${calculateTotal(subtotal: subtotal)}');
  print('Total 2: ${calculateTotal(subtotal: subtotal, discount: discount)}');
  print(
    'Total 3: ${calculateTotal(subtotal: subtotal, discount: discount, tax: tax)}',
  );
  print('Total 4: ${calculateTotal(subtotal: subtotal, tax: tax)}');
}

double calculateTotal({
  required double subtotal,
  double discount = 0,
  double tax = 0,
}) {
  double discountAmount = subtotal * (discount / 100);
  double afterDiscount = subtotal - discountAmount;
  double taxAmount = afterDiscount * (tax / 100);
  return afterDiscount + taxAmount;
}
