import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {

  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  Future placeOrder(Map<String,dynamic> data) async{

    await firestore.collection("orders").add(data);

  }

}