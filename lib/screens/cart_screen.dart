import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/cart_provider.dart';

class CartScreen extends StatelessWidget {

  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {

    var cart = Provider.of<CartProvider>(context);

    return Scaffold(

      appBar: AppBar(
        title: const Text("Cart"),
      ),

      body: ListView.builder(

        itemCount: cart.cart.length,

        itemBuilder:(context,index){

          var item = cart.cart[index];

          return ListTile(

            title: Text(item.product.name),

            subtitle: Text(
                "₹${item.product.offerPrice} x ${item.quantity}"),

            trailing: Row(

              mainAxisSize: MainAxisSize.min,

              children: [

                IconButton(
                    icon: const Icon(Icons.remove),
                    onPressed: (){
                      cart.decrease(index);
                    }),

                IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: (){
                      cart.increase(index);
                    }),
              ],
            ),
          );
        },
      ),

      bottomNavigationBar: ElevatedButton(

        onPressed: (){
          Navigator.pushNamed(context, "/checkout");
        },

        child: Text("Checkout ₹${cart.totalPrice()}"),
      ),
    );
  }
}