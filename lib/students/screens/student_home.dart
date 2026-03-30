import 'package:flutter/material.dart';
import 'student_dashboard.dart';
import 'event_notifications.dart';
import 'submit_complaint.dart';

class StudentHome extends StatefulWidget {
  const StudentHome({super.key});

  @override
  State<StudentHome> createState() => _StudentHomeState();
}

class _StudentHomeState extends State<StudentHome> {

  int currentIndex = 0;

  final screens = [
    const StudentDashboard(),
    const NotificationScreen(),
    const SubmitComplaint(),
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: screens[currentIndex],

      bottomNavigationBar: BottomNavigationBar(

        currentIndex: currentIndex,

        selectedItemColor: const Color(0xff2D6CDF),

        onTap: (index){
          setState(() {
            currentIndex = index;
          });
        },

        items: const [

          BottomNavigationBarItem(
              icon: Icon(Icons.dashboard),
              label: "Dashboard"
          ),

          BottomNavigationBarItem(
              icon: Icon(Icons.event),
              label: "Events"
          ),

          BottomNavigationBarItem(
              icon: Icon(Icons.report),
              label: "Complaint"
          ),

        ],
      ),
    );
  }
}