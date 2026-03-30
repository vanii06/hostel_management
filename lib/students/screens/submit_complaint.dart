import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class SubmitComplaint extends StatefulWidget {
  const SubmitComplaint({super.key});

  @override
  State<SubmitComplaint> createState() => _SubmitComplaintState();
}

class _SubmitComplaintState extends State<SubmitComplaint> {

  String complaintType = "Electrical";

  final descriptionController = TextEditingController();
  final roomController = TextEditingController();

  final dbRef = FirebaseDatabase.instance.ref();

  @override
  void dispose() {
    descriptionController.dispose();
    roomController.dispose();
    super.dispose();
  }

  Future<void> submitComplaint() async {
    try {
      String uid = FirebaseAuth.instance.currentUser!.uid;

      await dbRef.child("complaints").push().set({
        "studentId": uid,
        "type": complaintType,
        "description": descriptionController.text.trim(),
        "room": roomController.text.trim(),
        "status": "Pending",
      });

      if (!mounted) return; // ✅ AFTER ASYNC

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Complaint Submitted")),
      );

      // Optional: clear fields
      descriptionController.clear();
      roomController.clear();

    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Submission Failed")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Submit Complaint")),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            DropdownButtonFormField<String>(
              initialValue: complaintType,
              items: const [
                DropdownMenuItem(value: "Electrical", child: Text("Electrical")),
                DropdownMenuItem(value: "Plumbing", child: Text("Plumbing")),
                DropdownMenuItem(value: "WiFi", child: Text("WiFi")),
              ],
              onChanged: (value){
                setState(() {
                  complaintType = value!;
                });
              },
            ),

            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(labelText: "Description"),
            ),

            TextField(
              controller: roomController,
              decoration: const InputDecoration(labelText: "Room No"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: submitComplaint, // ✅ clean call
              child: const Text("Submit"),
            )
          ],
        ),
      ),
    );
  }
}