// lib/services/firestore_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Add data to a collection
  Future<void> addData(String collectionPath, Map<String, dynamic> data) async {
    try {
      await _db.collection(collectionPath).add(data);
    } catch (e) {
      throw Exception('Error adding data: $e');
    }
  }

  // Set data to a document (creates if not exists, overwrites if exists)
  Future<void> setData(String collectionPath, String docId, Map<String, dynamic> data) async {
    try {
      await _db.collection(collectionPath).doc(docId).set(data);
    } catch (e) {
      throw Exception('Error setting data: $e');
    }
  }

  // Update data in a document
  Future<void> updateData(String collectionPath, String docId, Map<String, dynamic> data) async {
    try {
      await _db.collection(collectionPath).doc(docId).update(data);
    } catch (e) {
      throw Exception('Error updating data: $e');
    }
  }

  // Get a single document
  Future<DocumentSnapshot> getDocument(String collectionPath, String docId) async {
    try {
      return await _db.collection(collectionPath).doc(docId).get();
    } catch (e) {
      throw Exception('Error getting document: $e');
    }
  }

  // Get all documents from a collection
  Future<QuerySnapshot> getCollection(String collectionPath) async {
    try {
      return await _db.collection(collectionPath).get();
    } catch (e) {
      throw Exception('Error getting collection: $e');
    }
  }

  // Stream of document changes (real-time updates)
  Stream<DocumentSnapshot> streamDocument(String collectionPath, String docId) {
    return _db.collection(collectionPath).doc(docId).snapshots();
  }

  // Stream of collection changes (real-time updates)
  Stream<QuerySnapshot> streamCollection(String collectionPath) {
    return _db.collection(collectionPath).snapshots();
  }

  // Delete a document
  Future<void> deleteDocument(String collectionPath, String docId) async {
    try {
      await _db.collection(collectionPath).doc(docId).delete();
    } catch (e) {
      throw Exception('Error deleting document: $e');
    }
  }
}
