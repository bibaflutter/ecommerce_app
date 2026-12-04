import 'package:ecommerce_app/models/product.dart';
import 'package:material_ui/material_ui.dart';

class Shop extends ChangeNotifier {
  // products for sale

  final List<Product> _shop = [
    //product 1
    Product(
      name: 'Black Hoodie', 
      price: 99.9, 
      description: 'Item description...', 
      imagePath: 'assets/images/hoodie.png'
    ),
    //product 2
    Product(
      name: 'Stylish Shoe', 
      price: 89.9, 
      description: 'Item description...', 
      imagePath: 'assets/images/shoe.png'
    ),
    //product 3
    Product(
      name: 'Glasses', 
      price: 79.9, 
      description: 'Item description...', 
      imagePath: 'assets/images/glasses.png'
    ),
    //product 4
    Product(
      name: 'Watch', 
      price: 69.9, 
      description: 'Item description...', 
      imagePath: 'assets/images/watch.png',
    ),
  ];

  // user cart

  List<Product> _cart = [];

  // get product list

  List<Product> get shop => _shop;

  // get user cart

  List<Product> get cart => _cart;

  // add item to cart

  void addItemToCart(Product item) {
    _cart.add(item);
    notifyListeners();
  }

  // remove item from cart
  void removeItemFromCart(Product item) {
    _cart.remove(item);
    notifyListeners();
  }
}