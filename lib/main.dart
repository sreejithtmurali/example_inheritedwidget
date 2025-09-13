import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shopping Cart Demo',
      home: ShoppingApp(),
    );
  }
}

// 1. InheritedWidget - The "Shared Storage"
class CartData extends InheritedWidget {
  final List<String> cartItems;
  final int totalItems;
  final double totalPrice;
  final Function(String) addItem;

  CartData({
    required this.cartItems,
    required this.totalItems,
    required this.totalPrice,
    required this.addItem,
    required Widget child,
  }) : super(child: child);

  // This is how child widgets access the data
  static CartData? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<CartData>();
  }

  @override
  bool updateShouldNotify(CartData oldWidget) {
    return cartItems.length != oldWidget.cartItems.length || totalPrice != oldWidget.totalPrice;
  }
}

// 2. Main App Widget (Manages the cart state)
class ShoppingApp extends StatefulWidget {
  @override
  _ShoppingAppState createState() => _ShoppingAppState();
}

class _ShoppingAppState extends State<ShoppingApp> {
  List<String> _cartItems = [];
  Map<String, double> _itemPrices = {
    'iPhone': 999.0,
    'MacBook': 1299.0,
    'AirPods': 199.0,
    'iPad': 599.0,
    'Apple Watch': 399.0,
  };

  void _addToCart(String item) {
    setState(() {
      _cartItems.add(item);
    });
  }

  double get _totalPrice {
    double total = 0;
    for (String item in _cartItems) {
      total += _itemPrices[item] ?? 0;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    // Wrap the entire app with InheritedWidget
    return CartData(
      cartItems: _cartItems,
      totalItems: _cartItems.length,
      totalPrice: _totalPrice,
      addItem: _addToCart,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Apple Store'),
          backgroundColor: Colors.blue,
          actions: [
            // Cart icon in AppBar can access cart data directly
            CartIconWidget(),
          ],
        ),
        body: Column(
          children: [
            // Product list
            Expanded(child: ProductListWidget()),
            // Cart summary at bottom
            CartSummaryWidget(),
          ],
        ),
      ),
    );
  }
}

// 3. Product List Widget (Can add items to cart)
class ProductListWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final products = ['iPhone', 'MacBook', 'AirPods', 'iPad', 'Apple Watch'];
    final prices = {
      'iPhone': 999.0,
      'MacBook': 1299.0,
      'AirPods': 199.0,
      'iPad': 599.0,
      'Apple Watch': 399.0,
    };

    return ListView.builder(
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        final price = prices[product]!;

        return Card(
          margin: EdgeInsets.all(8),
          child: ListTile(
            leading: Icon(Icons.phone_iphone, color: Colors.blue),
            title: Text(product),
            subtitle: Text('\$${price.toStringAsFixed(2)}'),
            trailing: ElevatedButton(
              onPressed: () {
                // Access InheritedWidget to add item
                final cartData = CartData.of(context);
                cartData?.addItem(product);

                // Show confirmation
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('$product added to cart!'),
                    duration: Duration(seconds: 1),
                  ),
                );
              },
              child: Text('Add to Cart'),
            ),
          ),
        );
      },
    );
  }
}

// 4. Cart Icon Widget (Shows cart count)
class CartIconWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Access cart data from anywhere in the widget tree
    final cartData = CartData.of(context);

    return Padding(
      padding: EdgeInsets.all(8.0),
      child: Stack(
        children: [
          Icon(Icons.shopping_cart, size: 30),
          if (cartData != null && cartData.totalItems > 0)
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                padding: EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(10),
                ),
                constraints: BoxConstraints(minWidth: 16, minHeight: 16),
                child: Text(
                  '${cartData.totalItems}',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// 5. Cart Summary Widget (Shows total price and items)
class CartSummaryWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Access cart data directly without prop drilling
    final cartData = CartData.of(context);

    if (cartData == null || cartData.totalItems == 0) {
      return Container(
        padding: EdgeInsets.all(16),
        color: Colors.grey[100],
        child: Text(
          'Your cart is empty',
          style: TextStyle(fontSize: 16),
          textAlign: TextAlign.center,
        ),
      );
    }

    return Container(
      padding: EdgeInsets.all(16),
      color: Colors.blue[50],
      child: Column(
        children: [
          Text(
            'Cart Summary',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text('Items: ${cartData.totalItems}'),
          Text(
            'Total: \$${cartData.totalPrice.toStringAsFixed(2)}',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          ElevatedButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text('Order Placed!'),
                  content: Text('Thank you for your purchase of \$${cartData.totalPrice.toStringAsFixed(2)}'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text('OK'),
                    ),
                  ],
                ),
              );
            },
            child: Text('Checkout'),
          ),
        ],
      ),
    );
  }
}

