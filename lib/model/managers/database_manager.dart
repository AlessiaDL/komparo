import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:komparo/model/objects/product.dart';

class DatabaseManager {
  DatabaseManager._internal();
  static final DatabaseManager _instance = DatabaseManager._internal();
  factory DatabaseManager() => _instance;



  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<Product>> watchProducts(){
  final productsStream = _firestore
      .collection('products')
      .snapshots().map((querySnapshot) => [for (final doc in querySnapshot.docs) Product.fromJson(doc.data(), doc.id)]);
  return productsStream;
  }
}