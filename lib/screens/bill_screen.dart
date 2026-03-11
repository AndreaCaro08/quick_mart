import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/cart_provider.dart';

class BillScreen extends StatelessWidget {

  const BillScreen({super.key});

  @override
  Widget build(BuildContext context) {

    var cart = Provider.of<CartProvider>(context);

    return Scaffold(

      appBar: AppBar(
        title: const Text("Bill"),
      ),

      body: Column(

        children: [

          Expanded(

            child: ListView.builder(

              itemCount: cart.cart.length,

              itemBuilder:(context,index){

                var item = cart.cart[index];

                return ListTile(

                  title: Text(item.product.name),

                  trailing: Text(
                      "₹${item.product.offerPrice * item.quantity}"),
                );
              },
            ),
          ),

          Text(
            "Total ₹${cart.totalPrice()}",
            style: const TextStyle(fontSize: 20),
          ),

          ElevatedButton(

            onPressed: (){
              cart.clearCart();
              Navigator.pushNamed(context, "/success");
            },

            child: const Text("Place Order"),
          )
        ],
      ),
    );
  }
}