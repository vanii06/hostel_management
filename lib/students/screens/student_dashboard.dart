import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'event_notifications.dart';

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    String userId = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Dashboard"),
        backgroundColor: const Color(0xff2D6CDF),

        actions: [

          // 🔴 NOTIFICATION ICON WITH BADGE
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('events')
                .snapshots(),

            builder: (context, snapshot) {

              int unreadCount = 0;

              if (snapshot.hasData) {
                var docs = snapshot.data!.docs;

                for (var doc in docs) {
                  Map<String, dynamic> data =
                      doc.data() as Map<String, dynamic>;

                  List seenBy = data.containsKey('seenBy')
                      ? data['seenBy']
                      : [];

                  if (!seenBy.contains(userId)) {
                    unreadCount++;
                  }
                }
              }

              return Stack(
                children: [

                  // 🔔 ICON
                  IconButton(
                    icon: const Icon(Icons.notifications),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const NotificationScreen(),
                        ),
                      );
                    },
                  ),

                  // 🔴 BADGE
                  if (unreadCount > 0)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 18,
                          minHeight: 18,
                        ),
                        child: Text(
                          unreadCount.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),

      body: const Center(
        child: Text("Welcome to Dashboard"),
      ),
    );
  }
}