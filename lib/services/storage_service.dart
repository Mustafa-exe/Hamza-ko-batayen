import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final Uuid _uuid = const Uuid();

  // Upload ticket photo
  Future<String> uploadTicketPhoto(File file, String ticketId) async {
    try {
      final fileName = '${_uuid.v4()}.jpg';
      final ref = _storage.ref().child('tickets/$ticketId/$fileName');
      
      final uploadTask = ref.putFile(file);
      final snapshot = await uploadTask;
      
      final downloadUrl = await snapshot.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      throw Exception('Failed to upload photo: $e');
    }
  }

  // Upload multiple photos
  Future<List<String>> uploadMultiplePhotos(
    List<File> files,
    String ticketId,
  ) async {
    final List<String> urls = [];
    
    for (final file in files) {
      final url = await uploadTicketPhoto(file, ticketId);
      urls.add(url);
    }
    
    return urls;
  }

  // Delete photo
  Future<void> deletePhoto(String url) async {
    try {
      final ref = _storage.refFromURL(url);
      await ref.delete();
    } catch (e) {
      throw Exception('Failed to delete photo: $e');
    }
  }

  // Delete multiple photos
  Future<void> deleteMultiplePhotos(List<String> urls) async {
    for (final url in urls) {
      await deletePhoto(url);
    }
  }
}
