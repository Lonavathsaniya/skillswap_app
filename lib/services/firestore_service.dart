import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> createUser(String uid, String name, String email, String role) {
    return _db.collection('users').doc(uid).set(
        {'uid': uid, 'name': name, 'email': email, 'role': role, 'skills': []});
  }

  Stream<QuerySnapshot> getSkillListings() {
    return _db.collection('skill_listings').snapshots();
  }

  Future<void> createSkillListing(
      String title, String description, String category, String mentorId) {
    return _db.collection('skill_listings').add({
      'title': title,
      'description': description,
      'category': category,
      'mentorId': mentorId,
      'createdAt': FieldValue.serverTimestamp()
    });
  }
}
