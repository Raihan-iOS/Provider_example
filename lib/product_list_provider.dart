import 'package:flutter/cupertino.dart';
import 'package:provider_example/product.dart';

class ProductListProvider extends ChangeNotifier {

  final List<Product> _productsList = [
  Product(
  id: 1,
  name: 'iPhone 11',
  price: 499.99,
  imageUrl: 'https://ipoint.ae/cdn/shop/files/Screen_Shot_2025-08-13_at_12.41.22_PM.png?v=1760555723&width=592',
  ),
  Product(
  id: 2,
  name: 'iPhone 11 Pro',
  price: 599.99,
  imageUrl: 'https://ipoint.ae/cdn/shop/files/Screen_Shot_2025-08-13_at_12.41.22_PM.png?v=1760555723&width=592',
  ),
  Product(
  id: 3,
  name: 'iPhone 12',
  price: 699.99,
  imageUrl: 'https://ipoint.ae/cdn/shop/files/Screen_Shot_2025-08-13_at_12.41.22_PM.png?v=1760555723&width=592',
  ),
  Product(
  id: 4,
  name: 'iPhone 12 Pro',
  price: 799.99,
  imageUrl: 'https://ipoint.ae/cdn/shop/files/Screen_Shot_2025-08-13_at_12.41.22_PM.png?v=1760555723&width=592',
  ),
  Product(
  id: 5,
  name: 'iPhone 13',
  price: 899.99,
  imageUrl: 'https://ipoint.ae/cdn/shop/files/Screen_Shot_2025-08-13_at_12.41.22_PM.png?v=1760555723&width=592',
  ),
  Product(
  id: 6,
  name: 'iPhone 13 Pro',
  price: 999.99,
  imageUrl: 'https://ipoint.ae/cdn/shop/files/Screen_Shot_2025-08-13_at_12.41.22_PM.png?v=1760555723&width=592',
  ),
  Product(
  id: 7,
  name: 'iPhone 14',
  price: 1099.99,
  imageUrl: 'https://ipoint.ae/cdn/shop/files/Screen_Shot_2025-08-13_at_12.41.22_PM.png?v=1760555723&width=592',
  ),
  Product(
  id: 8,
  name: 'iPhone 14 Pro',
  price: 1199.99,
  imageUrl: 'https://ipoint.ae/cdn/shop/files/Screen_Shot_2025-08-13_at_12.41.22_PM.png?v=1760555723&width=592',
  ),
  Product(
  id: 9,
  name: 'iPhone 15 Pro',
  price: 1299.99,
  imageUrl: 'https://ipoint.ae/cdn/shop/files/Screen_Shot_2025-08-13_at_12.41.22_PM.png?v=1760555723&width=592',
  ),
  Product(
  id: 10,
  name: 'iPhone 16 Pro Max',
  price: 1399.99,
  imageUrl: 'https://ipoint.ae/cdn/shop/files/Screen_Shot_2025-08-13_at_12.41.22_PM.png?v=1760555723&width=592',
  ),
  ];
  final List<Product> _cartProductList = [];
  List<Product> get getProductsList => _productsList;
  List<Product> get getCartProductsList => _cartProductList;
  int get getCartProductsCount => getCartProductsList.length;

  void addProductToCart(Product product) {
    for (Product productItem in _cartProductList) {
      if (productItem.id == product.id) {
        return; // product already exists
      }
    }
    _cartProductList.add(product);
    notifyListeners();
  }

  void removeFromCart(int id) {
    _cartProductList.removeWhere((product) => product.id == id);
    notifyListeners();
  }

  bool alreadyInCart(int id){
    return _cartProductList.where((product)=> product.id == id).isNotEmpty;

  }

}