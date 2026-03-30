import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class EventService {
  final _db = FirebaseFirestore.instance;

  // CREATE EVENT
  Future<void> createEvent({
    required String title,
    required String description,
    required String occasion,
    required DateTime date,
  }) async {

    DocumentReference eventRef = await _db.collection('events').add({
      'title': title,
      'description': description,
      'occasion': occasion,
      'date': date,
      'createdBy': FirebaseAuth.instance.currentUser!.uid,
      'timestamp': FieldValue.serverTimestamp(),
    });

    // CREATE NOTIFICATION
    await _db.collection('notifications').add({
      'eventId': eventRef.id,
      'message': "New Event: $title",
      'seenBy': [],
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  // GET EVENTS (REAL-TIME)
  Stream<QuerySnapshot> getEvents() {
    return _db
        .collection('events')
        .orderBy('date', descending: false)
        .snapshots();
  }

  // SUBMIT FEEDBACK
  Future<void> submitFeedback({
    required String eventId,
    required int rating,
    required String comment,
  }) async {
    await _db.collection('feedbacks').add({
      'eventId': eventId,
      'studentId': FirebaseAuth.instance.currentUser!.uid,
      'rating': rating,
      'comment': comment,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }
}