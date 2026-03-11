import 'package:flutter/material.dart';

class OrderTrackingScreen extends StatelessWidget {

  const OrderTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Order Tracking"),
      ),

      body: const Column(

        children: [

          ListTile(
            leading: Icon(Icons.check),
            title: Text("Order Placed"),
          ),

          ListTile(
            leading: Icon(Icons.check),
            title: Text("Preparing"),
          ),

          ListTile(
            leading: Icon(Icons.radio_button_unchecked),
            title: Text("Out for Delivery"),
          ),

          ListTile(
            leading: Icon(Icons.radio_button_unchecked),
            title: Text("Delivered"),
          ),

        ],
      ),
    );
  }
}