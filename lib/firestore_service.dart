import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference users = FirebaseFirestore.instance.collection(
    'users',
  );
  Future<void> createUser(String name, String description) {
    return users.add({
      'name': name,
      'description': description,
      'createdAt': DateTime.now(),
    });
  }

  Stream<QuerySnapshot> streamUsers() {
    return users.snapshots();
  }
}
