import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product_model.dart';
import '../provider/cart_provider.dart';

class ProductCard extends StatelessWidget {

  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {

    return Card(

      child: Column(

        children: [

          Image.asset(
            "assets/images/${product.image}",
            height: 80,
          ),

          Text(product.name),

          Text(
            "₹${product.price}",
            style: const TextStyle(
                decoration: TextDecoration.lineThrough),
          ),

          Text(
            "Offer ₹${product.offerPrice}",
            style: const TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold),
          ),

          ElevatedButton(

            onPressed: (){
              Provider.of<CartProvider>(context,
                  listen: false).addToCart(product);
            },

            child: const Text("Add to Cart"),
          )

        ],
      ),
    );
  }
}