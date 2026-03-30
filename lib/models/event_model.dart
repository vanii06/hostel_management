import 'package:cloud_firestore/cloud_firestore.dart';

class EventModel {
  final String id;
  final String title;
  final String description;
  final String occasion;
  final DateTime date;

  EventModel({
    required this.id,
    required this.title,
    required this.description,
    required this.occasion,
    required this.date,
  });

  factory EventModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return EventModel(
      id: doc.id,
      title: data['title'],
      description: data['description'],
      occasion: data['occasion'],
      date: (data['date'] as Timestamp).toDate(),
    );
  }
}