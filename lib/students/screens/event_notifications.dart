import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    String userId = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Notifications"),
        backgroundColor: const Color(0xff2D6CDF),
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('events') // ✅ events collection
            .orderBy('createdAt', descending: true)
            .snapshots(),

        builder: (context, snapshot) {

          // ⏳ Loading state
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // ❌ No data
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No Events Available"));
          }

          var events = snapshot.data!.docs;

          return ListView.builder(
            itemCount: events.length,
            itemBuilder: (context, index) {

              var doc = events[index];
              Map<String, dynamic> data =
                  doc.data() as Map<String, dynamic>;

              // ✅ SAFE seenBy handling (NO CRASH)
              List seenBy = data.containsKey('seenBy')
                  ? data['seenBy']
                  : [];

              bool isSeen = seenBy.contains(userId);

              return Card(
                elevation: 3,
                margin: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 6),

                child: ListTile(
                  leading: Icon(
                    Icons.notifications,
                    color: isSeen ? Colors.grey : Colors.blue,
                  ),

                  // 📌 EVENT TITLE
                  title: Text(
                    data['title'] ?? "No Title",
                    style: TextStyle(
                      fontWeight:
                          isSeen ? FontWeight.normal : FontWeight.bold,
                    ),
                  ),

                  // 📌 EVENT DETAILS
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text(data['description'] ?? ""),
                      const SizedBox(height: 4),

                      Text(
                        "📅 ${data['date'] ?? ''}",
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),

                  // 🔔 TAP ACTION
                  onTap: () async {

                    // ✅ MARK AS SEEN
                    await FirebaseFirestore.instance
                        .collection('events')
                        .doc(doc.id)
                        .update({
                      'seenBy': FieldValue.arrayUnion([userId])
                    });

                    // 👉 OPTIONAL: Navigate to feedback screen
                    /*
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => FeedbackScreen(eventId: doc.id),
                      ),
                    );
                    */
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}