import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class ViewMyComplaints extends StatelessWidget {
  const ViewMyComplaints({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final ref = FirebaseDatabase.instance.ref("complaints");

    return Scaffold(
      appBar: AppBar(title: const Text("My Complaints")),

      body: StreamBuilder(
        stream: ref.onValue, // 🔥 REAL-TIME LISTENER
        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data!.snapshot.value as Map?;

          if (data == null) {
            return const Center(child: Text("No complaints yet"));
          }

          // 🔥 Filter only current student's complaints
          final myComplaints = data.entries.where((e) {
            return e.value["studentId"] == user!.uid;
          }).toList();

          if (myComplaints.isEmpty) {
            return const Center(child: Text("No complaints found"));
          }

          return ListView.builder(
            itemCount: myComplaints.length,
            itemBuilder: (context, index) {

              final complaint = myComplaints[index].value;

              return Card(
                margin: const EdgeInsets.all(10),

                child: ListTile(
                  title: Text("${complaint["type"]} - Room ${complaint["room"]}"),

                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(complaint["description"]),
                      const SizedBox(height: 5),

                      // 🔥 STATUS (REAL-TIME UPDATE)
                      Text(
                        "Status: ${complaint["status"]}",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: complaint["status"] == "Resolved"
                              ? Colors.green
                              : complaint["status"] == "In Progress"
                                  ? Colors.orange
                                  : Colors.red,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}