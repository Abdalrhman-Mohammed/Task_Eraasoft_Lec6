class Product {
  String name;
  double price;
  int quantity;
  String category;

  Product({
    required this.name,
    required this.price,
    required this.quantity,
    this.category = 'General',
  });
}

void main() {
  Product p1 = Product(
    name: 'Laptop',
    price: 25000,
    quantity: 5,
    category: 'Electronics',
  );
  Product p2 = Product(
    name: 'Notebook',
    price: 35,
    quantity: 100,
  ); // هياخد General تلقائي
  Product p3 = Product(
    name: 'Coffee Mug',
    price: 120,
    quantity: 20,
    category: 'Kitchen',
  );

  print(
    'Product 1: ${p1.name} | Price: ${p1.price} | Qty: ${p1.quantity} | Category: ${p1.category}',
  );
  print(
    'Product 2: ${p2.name} | Price: ${p2.price} | Qty: ${p2.quantity} | Category: ${p2.category}',
  );
  print(
    'Product 3: ${p3.name} | Price: ${p3.price} | Qty: ${p3.quantity} | Category: ${p3.category}',
  );
}
