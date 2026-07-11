import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/application_model.dart';

class ApplicationService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> apply(OpportunityApplication application) async {
    await _db.collection('applications').add(application.toMap());
  }

  // Student: my applications, live
  Stream<List<OpportunityApplication>> myApplications(String studentId) {
    return _db
        .collection('applications')
        .where('studentId', isEqualTo: studentId)
        .snapshots()
        .map((snap) => snap.docs
            .map((d) => OpportunityApplication.fromMap(d.data(), d.id))
            .toList());
  }

  // Startup: applicants for one of my opportunities, live
  Stream<List<OpportunityApplication>> applicantsFor(String opportunityId) {
    return _db
        .collection('applications')
        .where('opportunityId', isEqualTo: opportunityId)
        .snapshots()
        .map((snap) => snap.docs
            .map((d) => OpportunityApplication.fromMap(d.data(), d.id))
            .toList());
  }

  // Startup: accept/reject
  Future<void> updateStatus(String applicationId, String status) async {
    await _db
        .collection('applications')
        .doc(applicationId)
        .update({'status': status});
  }
}