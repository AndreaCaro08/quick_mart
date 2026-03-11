import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'provider/cart_provider.dart';
import 'screens/home_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/bill_screen.dart';
import 'screens/order_success_screen.dart';
import 'screens/order_tracking_screen.dart';
import 'package:provider/provider.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(const QuickMart());
}

class QuickMart extends StatelessWidget {
  const QuickMart({super.key});

  @override
  Widget build(BuildContext context) {

    return MultiProvider(

      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "QuickMart",

        routes: {
          "/": (context) => const HomeScreen(),
          "/cart": (context) => const CartScreen(),
          "/checkout": (context) => const CheckoutScreen(),
          "/bill": (context) => const BillScreen(),
          "/success": (context) => const OrderSuccessScreen(),
          "/tracking": (context) => const OrderTrackingScreen(),
        },
      ),
    );
  }
}