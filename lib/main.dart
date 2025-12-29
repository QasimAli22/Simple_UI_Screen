import 'package:flutter/material.dart';
import 'contactus.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ServicesScreen(),
    );
  }
}

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  final List<Map<String, dynamic>> services = const [
    {
      "title": "Doctor Consultation",
      "description": "Connect with certified doctors online.",
      "icon": Icons.medical_services,
    },
    {
      "title": "Medicine Delivery",
      "description": "Fast home delivery of medicines.",
      "icon": Icons.local_pharmacy,
    },
    {
      "title": "Home Visit",
      "description": "Request a doctor to visit your home.",
      "icon": Icons.home_filled,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bridge Care Demo"),
        backgroundColor: const Color.fromARGB(255, 224, 150, 175),
      ),

      body: ListView.builder(
        itemCount: services.length,
        itemBuilder: (context, index) {
          final item = services[index];

          return Card(
            margin: const EdgeInsets.all(12),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Icon(item["icon"], size: 40),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item["title"],
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(item["description"]),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ContactUsScreen()),
          );
        },
        label: const Text("Contact Us"),
        icon: const Icon(Icons.contact_mail),
      ),
    );
  }
}
