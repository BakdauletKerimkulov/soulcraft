import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/shop_item_model.dart';

part 'shop_repository.g.dart';

/// Fetches shop catalog and user inventory from Firestore.
class ShopRepository {
  ShopRepository(this._db);
  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> get _catalogRef =>
      _db.collection('shopCatalog');

  CollectionReference<Map<String, dynamic>> _inventoryRef(String uid) =>
      _db.collection('users').doc(uid).collection('inventory');

  /// Stream of all shop items from server catalog.
  Stream<List<ShopItem>> watchCatalog() {
    return _catalogRef.snapshots().map((snap) =>
        snap.docs.map((doc) => ShopItem.fromJson({...doc.data(), 'id': doc.id})).toList());
  }

  /// Stream of user's owned item IDs.
  Stream<Set<String>> watchOwnedItems(String uid) {
    return _inventoryRef(uid).snapshots().map(
        (snap) => snap.docs.map((doc) => doc.id).toSet());
  }

  /// Purchase item via Cloud Function (to be implemented).
  /// For now — direct write as placeholder.
  Future<void> purchaseItem({
    required String uid,
    required String itemId,
  }) async {
    // TODO: replace with callable Cloud Function for server-side validation
    await _inventoryRef(uid).doc(itemId).set({
      'purchasedAt': FieldValue.serverTimestamp(),
    });
  }
}

@Riverpod(keepAlive: true)
ShopRepository shopRepository(Ref ref) {
  return ShopRepository(FirebaseFirestore.instance);
}
