import 'package:flutter/material.dart';
import '../data/product_data.dart';
import '../widgets/product_cart.dart';
import '../widgets/search_bar.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  String search = "";

  @override
  Widget build(BuildContext context) {

    var products = productList
        .where((p) => p.name
        .toLowerCase()
        .contains(search.toLowerCase()))
        .toList();

    return Scaffold(

      appBar: AppBar(
        title: const Text("QuickMart"),
      ),

      body: Column(

        children: [

          SearchBarWidget(
              onChanged: (value){
                setState(() {
                  search = value;
                });
              }),

          Expanded(

            child: GridView.builder(

              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2),

              itemCount: products.length,

              itemBuilder: (context,index){

                return ProductCard(
                    product: products[index]);

              },
            ),
          )
        ],
      ),

      floatingActionButton: FloatingActionButton(

        child: const Icon(Icons.shopping_cart),

        onPressed: (){
          Navigator.pushNamed(context, "/cart");
        },
      ),
    );
  }
}