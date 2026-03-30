import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class NotificationIcon extends StatelessWidget {
  const NotificationIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseFirestore.instance
          .collection('notifications')
          .snapshots(),
      builder: (context, snapshot) {

        if (!snapshot.hasData) {
          return const Icon(Icons.notifications);
        }

        String userId = FirebaseAuth.instance.currentUser!.uid;

        int unreadCount = snapshot.data!.docs.where((doc) {
          List seenBy = doc['seenBy'] ?? [];
          return !seenBy.contains(userId);
        }).length;

        return Stack(
          children: [
            const Icon(Icons.notifications, size: 28),

            if (unreadCount > 0)
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '$unreadCount',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}