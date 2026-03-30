import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/services/event_service.dart';
import 'feedback_screen.dart';

class EventListScreen extends StatelessWidget {
  const EventListScreen({super.key});

  bool isEventOver(DateTime date) {
    return DateTime.now().isAfter(date);
  }

  @override
  Widget build(BuildContext context) {

    final service = EventService();

    return Scaffold(
      appBar: AppBar(title: const Text("Events")),

      body: StreamBuilder(
        stream: service.getEvents(),
        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          var events = snapshot.data!.docs;

          return ListView.builder(
            itemCount: events.length,
            itemBuilder: (context, index) {

              var e = events[index];
              DateTime eventDate = (e['date'] as Timestamp).toDate();

              return Card(
                child: ListTile(
                  title: Text(e['title']),
                  subtitle: Text(e['description']),

                  trailing: isEventOver(eventDate)
                      ? IconButton(
                          icon: const Icon(Icons.feedback),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => FeedbackScreen(eventId: e.id),
                              ),
                            );
                          },
                        )
                      : const Text("Upcoming"),
                ),
              );
            },
          );
        },
      ),
    );
  }
}