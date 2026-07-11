import 'package:cloud_firestore/cloud_firestore.dart';

class OpportunityApplication {
  final String id;
  final String opportunityId;
  final String opportunityTitle;
  final String studentId;
  final String studentName;
  final String message;
  final String status; // 'pending' | 'accepted' | 'rejected'
  final DateTime appliedAt;

  OpportunityApplication({
    required this.id,
    required this.opportunityId,
    required this.opportunityTitle,
    required this.studentId,
    required this.studentName,
    required this.message,
    this.status = 'pending',
    required this.appliedAt,
  });

  factory OpportunityApplication.fromMap(Map<String, dynamic> map, String id) {
    return OpportunityApplication(
      id: id,
      opportunityId: map['opportunityId'] ?? '',
      opportunityTitle: map['opportunityTitle'] ?? '',
      studentId: map['studentId'] ?? '',
      studentName: map['studentName'] ?? '',
      message: map['message'] ?? '',
      status: map['status'] ?? 'pending',
      appliedAt: (map['appliedAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'opportunityId': opportunityId,
      'opportunityTitle': opportunityTitle,
      'studentId': studentId,
      'studentName': studentName,
      'message': message,
      'status': status,
      'appliedAt': Timestamp.fromDate(appliedAt),
    };
  }
}