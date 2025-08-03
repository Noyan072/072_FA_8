import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Digital ID Card',
      debugShowCheckedModeBanner: false,
      home: const IDCard(),
    );
  }
}

class IDCard extends StatelessWidget {
  const IDCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My ID Card"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Card(
          elevation: 8,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(
                  backgroundImage: AssetImage('assets/profile.jpg'),
                  radius: 50,
                ),
                const SizedBox(height: 10),
                const Text(
                  'Noyan Roy',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const Text(
                  'Department of CSE',
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
                const SizedBox(height: 10),
                const Divider(),

                const ListTile(
                  leading: Icon(Icons.badge),
                  title: Text("ID: 072"),
                ),
                const ListTile(
                  leading: Icon(Icons.email),
                  title: Text("noyanroy2002@gmail.com"),
                ),
                const ListTile(
                  leading: Icon(Icons.phone),
                  title: Text("+8801611644862"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
