import 'package:flutter/material.dart';

class OrderSuccessScreen extends StatelessWidget {

  const OrderSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Center(

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            const Icon(Icons.check_circle,
                color: Colors.green,
                size: 100),

            const Text(
              "Order Placed Successfully!",
              style: TextStyle(fontSize: 22),
            ),

            ElevatedButton(

              onPressed: (){
                Navigator.pushNamed(context, "/tracking");
              },

              child: const Text("Track Order"),
            )
          ],
        ),
      ),
    );
  }
}