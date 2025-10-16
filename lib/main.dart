import 'package:flutter/material.dart';

void main() {
  runApp(const ContactApp());
}

class ContactApp extends StatelessWidget {
  const ContactApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Simple Contact App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ContactPage(),
    );
  }
}

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  final List<Map<String, String>> contacts = const [
    {'name': 'Hasibul Hossain Shanto', 'number': '+8801789-123456'},
    {'name': 'Fahim', 'number': '+8801911-----'},
    {'name': 'Shourov', 'number': '+8801710----'},
    {'name': 'Kotha', 'number': '+8801622-----'},
    {'name': 'Sanjida', 'number': '+8801555----'},
    {'name': 'Mehedi', 'number': '+88013642----'},
    {'name': 'Tamim', 'number': '+88015787----'},
    {'name': 'kayes', 'number': '+8801686----'},
    {'name': 'Shakib', 'number': '+880183496----'},
    {'name': 'Asad', 'number': '+88016746874----'},
    {'name': 'Mostakim', 'number': '+88016235----'},
    {'name': 'Rakib', 'number': '+88016949736----'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contacts'),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          return ListTile(
            leading: const CircleAvatar(
              child: Icon(Icons.person),
            ),
            title: Text(contact['name']!),
            subtitle: Text(contact['number']!),
            trailing: const Icon(Icons.phone, color: Colors.green),
          );
        },
      ),
    );
  }
}
