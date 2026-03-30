// FILE: lib/warden/screens/create_event_screen.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class CreateEventScreen extends StatefulWidget {
  const CreateEventScreen({super.key});

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {

  final titleController = TextEditingController();
  final descController = TextEditingController();
  final occasionController = TextEditingController();

  DateTime? selectedDate;

  // ✅ FIXED FUNCTION (NO PARAMETERS)
  void createEvent() async {
    if (selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select a date")),
      );
      return;
    }

    await FirebaseFirestore.instance.collection('events').add({
      'title': titleController.text.trim(),
      'description': descController.text.trim(),
      'occasion': occasionController.text.trim(),
      'date': selectedDate!.toString(),
      'createdAt': Timestamp.now(),
      'seenBy': [],
    });

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Event Created Successfully")),
    );

    Navigator.pop(context);
  }

  // ✅ DATE PICKER FUNCTION
  Future<void> pickDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      initialDate: DateTime.now(),
    );

    if (pickedDate != null) {
      setState(() {
        selectedDate = pickedDate;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Create Event"),
        backgroundColor: const Color(0xff2D6CDF),
      ),

      body: SingleChildScrollView(   // ✅ PREVENT OVERFLOW
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            children: [

              // EVENT TITLE
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: "Event Title",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              // DESCRIPTION
              TextField(
                controller: descController,
                decoration: const InputDecoration(
                  labelText: "Description",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              // OCCASION
              TextField(
                controller: occasionController,
                decoration: const InputDecoration(
                  labelText: "Occasion",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              // DATE PICKER BUTTON
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Text(
                    selectedDate == null
                        ? "No Date Selected"
                        : "Date: ${selectedDate!.toLocal().toString().split(' ')[0]}",
                    style: const TextStyle(fontSize: 16),
                  ),

                  ElevatedButton(
                    onPressed: pickDate,
                    child: const Text("Select Date"),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // CREATE EVENT BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: createEvent,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    backgroundColor: const Color(0xff2D6CDF),
                  ),
                  child: const Text(
                    "Create Event",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}