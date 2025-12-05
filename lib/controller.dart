import 'firestore_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Controller {
  final FirestoreService _service = FirestoreService();
  Stream<QuerySnapshot> streamUsers() {
    return _service.streamUsers();
  }

  Future<void> createUsers(String name, String description) {
    return _service.createUser(name, description);
  }
}
