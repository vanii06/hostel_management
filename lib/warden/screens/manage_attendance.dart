import 'package:flutter/material.dart';

class ManageAttendance extends StatelessWidget {

  const ManageAttendance({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Manage Attendance"),
        backgroundColor: const Color(0xff2D6CDF),
      ),

      body: ListView(

        children: const [

          CheckboxListTile(
            value: true,
            onChanged: null,
            title: Text("Amit Sharma"),
          ),

          CheckboxListTile(
            value: false,
            onChanged: null,
            title: Text("Neha Patel"),
          ),

          CheckboxListTile(
            value: true,
            onChanged: null,
            title: Text("Rahul Singh"),
          ),

        ],
      ),
    );
  }
}