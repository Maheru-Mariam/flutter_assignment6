import 'package:flutter/material.dart';
import 'package:flutter_assignment6/profilepage.dart';

class homepage extends StatelessWidget {
  const homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Homepage"),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.settings)),
        ],
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.purple, Color(0xFFCE93D8)], // purple gradient
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              accountName: Text("Maheru Mariam"),
              accountEmail: Text("maheru@gmail.com"),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                backgroundImage: AssetImage("assets/images/yona of the dawn.webp"),
              ),
            ),

            ListTile(
              leading: const Icon(Icons.dashboard, color: Colors.purple),
              title: const Text("Dashboard"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.person, color: Colors.purple),
              title: const Text("Profile"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.settings, color: Colors.purple),
              title: const Text("Settings"),
              onTap: () {},
            ),
            const ListTile(
              leading: Icon(Icons.logout, color: Colors.red),
              title: Text("Logout"),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Profilepage(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      foregroundColor: Colors.white,
                      fixedSize: const Size(130, 30),
                    ),
                    child: const Text("Navigation"),
                  ),

                  const SizedBox(width: 12), // ← GAP ADDED HERE

                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.purple),
                      foregroundColor: Colors.purple,
                    ),
                    child: const Text("No, Click Me"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      body: const Center(
        child: Text(
          "Welcome to the Homepage!",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.purple,
          ),
        ),
      ),
    );
  }
}
