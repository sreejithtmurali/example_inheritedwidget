# example_inheritedwidget
🔥 KEY LEARNING POINTS:

1. WITHOUT InheritedWidget (Bad way):
   ShoppingApp → ProductList → ListTile (pass addToCart function)
   ShoppingApp → AppBar → CartIcon (pass cart count)
   ShoppingApp → CartSummary (pass total price)

2. WITH InheritedWidget (Good way):
   Any widget can directly access:
    - CartData.of(context).totalItems
    - CartData.of(context).totalPrice
    - CartData.of(context).addItem()

3. Real-world benefits:
    - No prop drilling through multiple widgets
    - Easy to add new widgets that need cart data
    - Cleaner, more maintainable code
    - Automatic updates when cart changes

4. Think of it as:
   InheritedWidget = Global storage accessible by any child
   Perfect for: User data, Theme, Shopping cart, Settings, etc.
   
A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
