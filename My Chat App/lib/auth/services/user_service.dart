import 'package:cloud_firestore/cloud_firestore.dart';

class UserService {
  final CollectionReference _usersCollection = FirebaseFirestore.instance.collection('users');

  Future<void> updateUser(String uid, String name) {
    return _usersCollection.doc(uid).update({'name': name});
  }

  Future<DocumentSnapshot> getUser(String uid) {
    return _usersCollection.doc(uid).get();
  }

  Stream<QuerySnapshot> getUsers() {
    return _usersCollection.snapshots();
  }
}
