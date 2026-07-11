import 'package:cloud_firestore/cloud_firestore.dart';

class Opportunity {
  final String id;
  final String title;
  final String description;
  final String category;
  final String startupId;
  final String startupName;
  final bool isOpen;
  final DateTime createdAt;

  Opportunity({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.startupId,
    required this.startupName,
    this.isOpen = true,
    required this.createdAt,
  });

  factory Opportunity.fromMap(Map<String, dynamic> map, String id) {
    return Opportunity(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      category: map['category'] ?? 'Other',
      startupId: map['startupId'] ?? '',
      startupName: map['startupName'] ?? '',
      isOpen: map['isOpen'] ?? true,
      createdAt: (map['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'category': category,
      'startupId': startupId,
      'startupName': startupName,
      'isOpen': isOpen,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}