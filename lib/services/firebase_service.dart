import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // User ID (Firebase'de gördüğümüz)
  static const String userId = 'WorptT2qE6rhUmxUdEgk';

  // Kullanıcı verisini getir
  Future<UserModel?> getUserData() async {
    try {
      final doc = await _firestore.collection('users').doc(userId).get();

      if (doc.exists) {
        return UserModel.fromFirestore(doc.data()!);
      }
      return null;
    } catch (e) {
      // Error getting user data
      return null;
    }
  }

  // Kullanıcı verisini stream olarak dinle
  Stream<UserModel?> getUserStream() {
    return _firestore
        .collection('users')
        .doc(userId)
        .snapshots()
        .map((doc) {
      if (doc.exists) {
        return UserModel.fromFirestore(doc.data()!);
      }
      return null;
    });
  }

  // Yeni transfer ekle (New Balance için)
  Future<void> addNewBalance(String balanceAmount) async {
    try {
      // new_balances koleksiyonuna ekle
      final docRef = await _firestore.collection('new_balances').add({
        'amount': double.tryParse(balanceAmount) ?? 0.0,
        'user_id': userId,
        'timestamp': FieldValue.serverTimestamp(),
        'created_at': DateTime.now().toIso8601String(),
      });

      print('New balance added with ID: ${docRef.id}');
    } catch (e) {
      print('Error adding new balance: $e');
      rethrow;
    }
  }

  // Bakiye güncelle
  Future<void> updateBalance(double newBalance) async {
    try {
      await _firestore.collection('users').doc(userId).update({
        'balance': newBalance,
      });
    } catch (e) {
      // Error updating balance
      rethrow;
    }
  }
}
