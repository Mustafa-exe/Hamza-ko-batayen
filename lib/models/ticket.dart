import 'package:cloud_firestore/cloud_firestore.dart';

class Ticket {
  final String ticketId;
  final String location;
  final String category;
  final String issueDescription;
  final String priority;
  final String status;
  final String reportedBy;
  final String reportedByUid;
  final List<String> photoUrls;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? resolvedBy;
  final String? resolvedByUid;
  final String? resolutionNotes;
  final DateTime? resolvedAt;

  Ticket({
    required this.ticketId,
    required this.location,
    required this.category,
    required this.issueDescription,
    required this.priority,
    required this.status,
    required this.reportedBy,
    required this.reportedByUid,
    required this.photoUrls,
    required this.createdAt,
    required this.updatedAt,
    this.resolvedBy,
    this.resolvedByUid,
    this.resolutionNotes,
    this.resolvedAt,
  });

  factory Ticket.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Ticket(
      ticketId: data['ticketId'] ?? '',
      location: data['location'] ?? '',
      category: data['category'] ?? '',
      issueDescription: data['issueDescription'] ?? '',
      priority: data['priority'] ?? 'medium',
      status: data['status'] ?? 'open',
      reportedBy: data['reportedBy'] ?? '',
      reportedByUid: data['reportedByUid'] ?? '',
      photoUrls: List<String>.from(data['photoUrls'] ?? []),
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
      resolvedBy: data['resolvedBy'],
      resolvedByUid: data['resolvedByUid'],
      resolutionNotes: data['resolutionNotes'],
      resolvedAt: data['resolvedAt'] != null
          ? (data['resolvedAt'] as Timestamp).toDate()
          : null,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'ticketId': ticketId,
      'location': location,
      'category': category,
      'issueDescription': issueDescription,
      'priority': priority,
      'status': status,
      'reportedBy': reportedBy,
      'reportedByUid': reportedByUid,
      'photoUrls': photoUrls,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'resolvedBy': resolvedBy,
      'resolvedByUid': resolvedByUid,
      'resolutionNotes': resolutionNotes,
      'resolvedAt': resolvedAt != null ? Timestamp.fromDate(resolvedAt!) : null,
    };
  }

  Ticket copyWith({
    String? ticketId,
    String? location,
    String? category,
    String? issueDescription,
    String? priority,
    String? status,
    String? reportedBy,
    String? reportedByUid,
    List<String>? photoUrls,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? resolvedBy,
    String? resolvedByUid,
    String? resolutionNotes,
    DateTime? resolvedAt,
  }) {
    return Ticket(
      ticketId: ticketId ?? this.ticketId,
      location: location ?? this.location,
      category: category ?? this.category,
      issueDescription: issueDescription ?? this.issueDescription,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      reportedBy: reportedBy ?? this.reportedBy,
      reportedByUid: reportedByUid ?? this.reportedByUid,
      photoUrls: photoUrls ?? this.photoUrls,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      resolvedBy: resolvedBy ?? this.resolvedBy,
      resolvedByUid: resolvedByUid ?? this.resolvedByUid,
      resolutionNotes: resolutionNotes ?? this.resolutionNotes,
      resolvedAt: resolvedAt ?? this.resolvedAt,
    );
  }
}
