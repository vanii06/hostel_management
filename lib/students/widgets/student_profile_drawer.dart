import 'package:flutter/material.dart';

class StudentProfileDrawer extends StatelessWidget {
  const StudentProfileDrawer({super.key});

  @override
  Widget build(BuildContext context) {

    return Drawer(

      child: Column(

        children: [

          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(
              color: Color(0xff2D6CDF),
            ),

            accountName: const Text("Vaishnavi"),
            accountEmail: const Text("student@gmail.com"),

            currentAccountPicture: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person,size: 35),
            ),
          ),

          ListTile(
            leading: const Icon(Icons.person),
            title: const Text("Profile"),
            onTap: () {},
          ),

          ListTile(
            leading: const Icon(Icons.history),
            title: const Text("Complaint History"),
            onTap: () {},
          ),

          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text("Settings"),
            onTap: () {},
          ),

          const Divider(),

          ListTile(
            leading: const Icon(Icons.logout,color: Colors.red),
            title: const Text("Logout"),
            onTap: () {
              Navigator.pop(context);
            },
          )

        ],
      ),
    );
  }
}