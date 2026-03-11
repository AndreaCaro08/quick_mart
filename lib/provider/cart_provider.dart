import 'package:flutter/material.dart';
import '../models/cart_model.dart';
import '../models/product_model.dart';

class CartProvider extends ChangeNotifier {

  List<CartItem> cart = [];

  void addToCart(Product product){

    int index =
    cart.indexWhere((item) => item.product.name == product.name);

    if(index >=0){
      cart[index].quantity++;
    }
    else{
      cart.add(CartItem(product: product));
    }

    notifyListeners();
  }

  void increase(int index){
    cart[index].quantity++;
    notifyListeners();
  }

  void decrease(int index){

    if(cart[index].quantity >1){
      cart[index].quantity--;
    }

    notifyListeners();
  }

  int totalPrice(){

    int total = 0;

    for(var item in cart){
      total += item.product.offerPrice * item.quantity;
    }

    return total;
  }

  void clearCart(){
    cart.clear();
    notifyListeners();
  }

}