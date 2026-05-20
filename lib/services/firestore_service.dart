import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/ticket.dart';
import '../models/app_user.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ========== TICKETS ==========
  
  // Create ticket
  Future<void> createTicket(Ticket ticket) async {
    await _firestore
        .collection('tickets')
        .doc(ticket.ticketId)
        .set(ticket.toFirestore());
  }

  // Update ticket
  Future<void> updateTicket(String ticketId, Map<String, dynamic> data) async {
    data['updatedAt'] = Timestamp.now();
    await _firestore.collection('tickets').doc(ticketId).update(data);
  }

  // Get ticket by ID
  Future<Ticket?> getTicket(String ticketId) async {
    final doc = await _firestore.collection('tickets').doc(ticketId).get();
    if (!doc.exists) return null;
    return Ticket.fromFirestore(doc);
  }

  // Stream all tickets (for admin)
  Stream<List<Ticket>> streamAllTickets() {
    return _firestore
        .collection('tickets')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => Ticket.fromFirestore(doc)).toList());
  }

  // Stream user tickets (for reporter)
  Stream<List<Ticket>> streamUserTickets(String uid) {
    return _firestore
        .collection('tickets')
        .where('reportedByUid', isEqualTo: uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => Ticket.fromFirestore(doc)).toList());
  }

  // Stream tickets with filters
  Stream<List<Ticket>> streamTicketsWithFilters({
    String? status,
    String? location,
    String? category,
    String? priority,
  }) {
    Query query = _firestore.collection('tickets');

    if (status != null) {
      query = query.where('status', isEqualTo: status);
    }
    if (location != null) {
      query = query.where('location', isEqualTo: location);
    }
    if (category != null) {
      query = query.where('category', isEqualTo: category);
    }
    if (priority != null) {
      query = query.where('priority', isEqualTo: priority);
    }

    query = query.orderBy('createdAt', descending: true);

    return query.snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => Ticket.fromFirestore(doc)).toList());
  }

  // ========== CONFIG ==========
  
  // Get locations
  Future<List<String>> getLocations() async {
    final doc = await _firestore.collection('config').doc('locations').get();
    if (!doc.exists) return [];
    return List<String>.from(doc.data()?['list'] ?? []);
  }

  // Get categories
  Future<List<String>> getCategories() async {
    final doc = await _firestore.collection('config').doc('categories').get();
    if (!doc.exists) return [];
    return List<String>.from(doc.data()?['list'] ?? []);
  }

  // Update locations
  Future<void> updateLocations(List<String> locations) async {
    await _firestore.collection('config').doc('locations').set({
      'list': locations,
    });
  }

  // Update categories
  Future<void> updateCategories(List<String> categories) async {
    await _firestore.collection('config').doc('categories').set({
      'list': categories,
    });
  }

  // ========== USERS ==========
  
  // Get user
  Future<AppUser?> getUser(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    if (!doc.exists) return null;
    return AppUser.fromFirestore(doc);
  }

  // Stream all users (for admin)
  Stream<List<AppUser>> streamAllUsers() {
    return _firestore
        .collection('users')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => AppUser.fromFirestore(doc)).toList());
  }

  // Update user role
  Future<void> updateUserRole(String uid, String role) async {
    await _firestore.collection('users').doc(uid).update({
      'role': role,
    });
  }

  // Get admin FCM tokens
  Future<List<String>> getAdminFCMTokens() async {
    final snapshot = await _firestore
        .collection('users')
        .where('role', isEqualTo: 'admin')
        .get();

    return snapshot.docs
        .map((doc) => doc.data()['fcmToken'] as String?)
        .where((token) => token != null)
        .cast<String>()
        .toList();
  }

  // Get user FCM token
  Future<String?> getUserFCMToken(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    return doc.data()?['fcmToken'];
  }
}
