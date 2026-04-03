import 'package:flutter/widgets.dart';
import 'package:frontend_project/data/models/product.dart';

class CartProvider extends ChangeNotifier {
  final List<Product> _cartItem = [];

  List<Product> get cartItem => _cartItem;

  // function add to cart
  void addToCart(Product pro) {
    _cartItem.add(
      Product(
        id: pro.id,
        title: pro.title,
        price: pro.price,
        description: pro.description,
        category: pro.category,
        image: pro.image,
        rating: pro.rating,
        specs: pro.specs,
        qty: pro.qty,
      ),
    );
  }

  void decrement(int index) {
    cartItem[index].qty = cartItem[index].qty! - 1;
    if (cartItem[index].qty == 0) {
      cartItem.removeAt(index);
    }
    notifyListeners();
  }

  void increment(int index) {
    cartItem[index].qty = cartItem[index].qty! + 1;
    notifyListeners();
  }

  double subTotal(){
    double sum = 0;
    for(int i = 0; i<cartItem.length;i++){
      sum+= cartItem[i].qty!*cartItem[i].price;
    }
    return sum;
  }

  void removeItem(int index){
    cartItem.removeAt(index);
    notifyListeners();
  }
}
