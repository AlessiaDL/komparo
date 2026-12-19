import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:komparo/model/objects/favorite.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/model/support/avatar_reference.dart';

class DatabaseManager {
  DatabaseManager._internal();
  static final DatabaseManager _instance = DatabaseManager._internal();
  factory DatabaseManager() => _instance;



  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<Product>> watchProducts(){
  final productsStream = _firestore
      .collection('products')
      .snapshots().map((snapshot) => [for (final doc in snapshot.docs) Product.fromJson(doc.data(), doc.id)]);
  return productsStream;
  }

  //gestione preferiti

  CollectionReference<Map<String, dynamic>> _favoritesOf(String userId) {
    return _firestore.collection('users').doc(userId).collection('favorites');
  }

  Stream<List<Favorite>> watchFavorites(String userId) {
    return _favoritesOf(userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => [for (final doc in snapshot.docs) Favorite.fromJson(doc.data(), doc.id)]);
  }

  Future<void> toggleFavorite(String userId, String productId, bool isFavorite) async {
    final doc = _favoritesOf(userId).doc(productId);
    if (isFavorite) {
      await doc.delete();
    } else {
      await doc.set(Favorite(productId: productId).toJson());
    }
  }

  Future<void> setAvatarReference(String userId, AvatarReference avatarReference) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .set(avatarReference.toMap(), SetOptions(merge: true));
  }

  Stream<AvatarReference?> avatarReferenceStream(String userId) {
    final reference = _firestore.collection('users').doc(userId);
    final snapshots = reference.snapshots();
    return snapshots.map((snapshot) => AvatarReference.fromMap(snapshot.data()));
  }
}
