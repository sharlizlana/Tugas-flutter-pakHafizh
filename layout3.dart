import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Profile Screen",
          style: TextStyle(
            fontWeight: FontWeight.bold, // biar tebal
          ),
        ),
        centerTitle: true, // biar ke tengah
        backgroundColor: Color.fromARGB(255, 255, 182, 206),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundColor: Color.fromARGB(255, 255, 182, 206),
                  child: Icon(Icons.person, size: 40, color: Colors.white),
                ),
                const SizedBox(width: 16),
                // Nama + Keterangan di samping foto
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Wijaya Wahyuda",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text("Gamers", style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Baris 3 icon
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const [
              Column(children: [Icon(Icons.post_add), Text("Posts")]),
              Column(children: [Icon(Icons.people), Text("Followers")]),
              Column(children: [Icon(Icons.person_add), Text("Following")]),
            ],
          ),

          const Divider(),

          // Menu bawah
          Expanded(
            child: ListView(
              children: const [
                ListTile(
                  leading: Icon(Icons.settings),
                  title: Text("Settings"),
                ),
                ListTile(
                  leading: Icon(Icons.history),
                  title: Text("Order History"),
                ),
                ListTile(leading: Icon(Icons.logout), title: Text("Logout")),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
