import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:komparo/model/objects/favorite.dart';
import 'package:komparo/model/objects/price_alert.dart';
import 'package:komparo/model/objects/price_point.dart';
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

  Stream<List<PricePoint>> watchPriceHistory(String productId, int days) {
    final limit = DateTime.now().subtract(Duration(days: days));
    return _firestore
        .collection('products')
        .doc(productId)
        .collection('price_history')
        .where('date', isGreaterThanOrEqualTo: Timestamp.fromDate(limit))
        .orderBy('date')
        .snapshots()
        .map((snapshot) => [for (final doc in snapshot.docs) PricePoint.fromJson(doc.data(), doc.id)]);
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

  Stream<bool> watchIsFavorite(String userId, String productId) {
    return _favoritesOf(userId)
        .doc(productId)
        .snapshots()
        .map((snapshot) => snapshot.exists);
  }

  Future<void> toggleFavorite(String userId, String productId, bool isFavorite) async {
    final doc = _favoritesOf(userId).doc(productId);
    if (isFavorite) {
      await doc.delete();
    } else {
      await doc.set(Favorite(productId: productId).toJson());
    }
  }

  //gestione avvisi

  CollectionReference<Map<String, dynamic>> _alertsOf(String userId) {
    return _firestore.collection('users').doc(userId).collection('alerts');
  }

  Stream<List<PriceAlert>> watchAlerts(String userId) {
    return _alertsOf(userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => [for (final doc in snapshot.docs) PriceAlert.fromJson(doc.data(), doc.id)]);
  }

  Stream<PriceAlert?> watchAlert(String userId, String productId) {
    return _alertsOf(userId).doc(productId).snapshots().map((snapshot) {
      if (!snapshot.exists) {
        return null;
      }
      return PriceAlert.fromJson(snapshot.data()!, snapshot.id);
    });
  }

  Future<void> setAlert(String userId, String productId, double targetPrice) async {
    final alert = PriceAlert(productId: productId, targetPrice: targetPrice);
    await _alertsOf(userId).doc(productId).set(alert.toJson());
  }

  Future<void> deleteAlert(String userId, String productId) async {
    await _alertsOf(userId).doc(productId).delete();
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
