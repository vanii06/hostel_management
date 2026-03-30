// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:hostel_management/warden/screens/complaint_list.dart';
import 'manage_attendance.dart';
import 'create_event.dart';
class WardenDashboard extends StatelessWidget {

  const WardenDashboard({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Warden Dashboard"),
        backgroundColor: const Color(0xff2D6CDF),
      ),

      body: SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(

          children: [

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),

              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,

              children: [

                                  dashboardCard(
                          "View Complaints",
                          Icons.list_alt,
                          Colors.blue,
                          () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ViewComplaintsScreen(),
                              ),
                            );
                          },
                        ),

                dashboardCard("Manage Attendance", Icons.check_circle, Colors.green,
                          () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>ManageAttendance(),
                              ),
                            );
                          },),

                dashboardCard("Post Events", Icons.event, Colors.orange,
                          () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>CreateEventScreen(),
                              ),
                            );
                          },),

                dashboardCard("Leave Approvals", Icons.assignment, Colors.purple,
                          () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ManageAttendance(),
                              ),
                            );
                          },),

              ],
            ),

            const SizedBox(height: 25),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Recent Updates",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade800),
              ),
            ),

            const SizedBox(height: 10),

            updateCard("New Complaint: AC Not Working"),

            updateCard("Event Feedback Submitted")

          ],
        ),
      ),
      ),
    );
  }

  Widget dashboardCard(
  String title,
  IconData icon,
  Color color,
  VoidCallback? onTap,   // ✅ added onTap
) {
  return InkWell(         // ✅ added click support
    onTap: onTap,
    child: Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 5)
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.2),
            radius: 28,
            child: Icon(icon, color: color),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w600),
          )
        ],
      ),
    ),
  );
}
  Widget updateCard(String text){

    return Card(
      child: ListTile(
        leading: const Icon(Icons.notifications,color: Colors.blue),
        title: Text(text),
      ),
    );
  }
}