import 'package:cloud_firestore/cloud_firestore.dart';

class UserController {
  final CollectionReference<Map<String, dynamic>> _users =
      FirebaseFirestore.instance.collection('users');

  // Ambil semua data users secara real-time
  Stream<QuerySnapshot<Map<String, dynamic>>> streamUsers() {
    return _users.orderBy('createdAt', descending: true).snapshots();
  }

  // Tambah data users ke database
  Future<void> createUsers({
    required String name,
    required String description,
  }) async {
    await _users.add({
      'name': name,
      'description': description,
      'createdAt': DateTime.now().toIso8601String(),
    });
  }
}