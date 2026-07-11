import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/opportunity_model.dart';

class OpportunityService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // CREATE
  Future<void> postOpportunity(Opportunity opportunity) async {
    await _db.collection('opportunities').add(opportunity.toMap());
  }

  // READ — live stream: updates arrive instantly, no refresh needed
  Stream<List<Opportunity>> opportunitiesStream() {
    return _db
        .collection('opportunities')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Opportunity.fromMap(doc.data(), doc.id))
            .toList());
  }

  // UPDATE — e.g. closing an opportunity
  Future<void> setOpenStatus(String id, bool isOpen) async {
    await _db.collection('opportunities').doc(id).update({'isOpen': isOpen});
  }

  // DELETE
  Future<void> deleteOpportunity(String id) async {
    await _db.collection('opportunities').doc(id).delete();
  }
}