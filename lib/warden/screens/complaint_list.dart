import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class ViewComplaintsScreen extends StatefulWidget {
  const ViewComplaintsScreen({super.key});

  @override
  State<ViewComplaintsScreen> createState() => _ViewComplaintsScreenState();
}

class _ViewComplaintsScreenState extends State<ViewComplaintsScreen> {
  final complaintsRef = FirebaseDatabase.instance.ref("complaints");

  void updateStatus(String complaintId, String status) {
    complaintsRef.child(complaintId).update({"status": status});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("All Complaints")),
      body: StreamBuilder(
        stream: complaintsRef.orderByChild("timestamp").onValue,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final data =
              snapshot.data!.snapshot.value as Map<dynamic, dynamic>?;

          if (data == null) {
            return const Center(child: Text("No complaints submitted yet."));
          }

          final complaintsList = data.entries.toList();

          return ListView.builder(
            itemCount: complaintsList.length,
            itemBuilder: (context, index) {
              final complaint = complaintsList[index].value;
              final complaintId = complaintsList[index].key;

              return Card(
                margin:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  title: Text(
                      "${complaint["type"]} - ${complaint["room"]}"),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(complaint["description"]),
                      Text(
                        "Status: ${complaint["status"]}",
                        style: const TextStyle(
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  trailing: PopupMenuButton<String>(
                    onSelected: (status) =>
                        updateStatus(complaintId, status),
                    itemBuilder: (context) => const [
                      PopupMenuItem(
                          value: "Pending", child: Text("Pending")),
                      PopupMenuItem(
                          value: "In Progress",
                          child: Text("In Progress")),
                      PopupMenuItem(
                          value: "Resolved",
                          child: Text("Resolved")),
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