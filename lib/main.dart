// Import Flutter Material Design package
import 'package:flutter/material.dart';

// Starting point of the Flutter application
void main() {
  runApp(const MyApp());
}

// Root widget of the application
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      // Hide debug banner
      debugShowCheckedModeBanner: false,

      // App title
      title: 'Contact List',

      // App theme
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
      ),

      // First screen shown when app starts
      home: const ContactListScreen(),
    );
  }
}

// Contact List Screen
class ContactListScreen extends StatelessWidget {
  const ContactListScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // Dummy data for contacts
    final List<Map<String, String>> contacts = [
      {
        'name': 'Jawad',
        'phone': '01877-777777',
      },
      {
        'name': 'Ferdous',
        'phone': '01673-777777',
      },
      {
        'name': 'Hasan',
        'phone': '01745-777777',
      },
      {
        'name': 'Hasan',
        'phone': '01745-777777',
      },
      {
        'name': 'Hasan',
        'phone': '01745-777777',
      },
    ];

    return Scaffold(

      // Top app bar
      appBar: AppBar(

        // Center title
        centerTitle: true,

        // App bar title
        title: const Text(
          'Contact List',

          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        // App bar color
        backgroundColor: Colors.blueGrey,
      ),

      // Main body of screen
      body: Padding(

        // Space around all widgets
        padding: const EdgeInsets.all(12),

        child: Column(
          children: [

            // Name input field
            TextFormField(

              // Default text shown
              initialValue: "Hasan",

              decoration: const InputDecoration(

                // Border around text field
                border: OutlineInputBorder(),
              ),
            ),

            // Gap between widgets
            const SizedBox(height: 10),

            // Phone input field
            TextFormField(

              // Default phone number
              initialValue: "01745-777777",

              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            // Add button
            SizedBox(

              // Take full width
              width: double.infinity,

              child: ElevatedButton(

                // No functionality needed
                onPressed: () {},

                style: ElevatedButton.styleFrom(

                  // Button color
                  backgroundColor: Colors.blueGrey,

                  // Button height
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                  ),
                ),

                child: const Text(

                  // Button text
                  "Add",

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Takes remaining screen space
            Expanded(

              // Scrollable contact list
              child: ListView.builder(

                // Total number of contacts
                itemCount: contacts.length,

                itemBuilder: (context, index) {

                  // Single contact card
                  return Card(

                    // Light grey background
                    color: Colors.grey.shade100,

                    // Card shadow
                    elevation: 1,

                    // Margin between cards
                    margin: const EdgeInsets.only(
                      bottom: 10,
                    ),

                    child: ListTile(

                      // Left icon
                      leading: const Icon(
                        Icons.person,
                        size: 35,
                        color: Colors.brown,
                      ),

                      // Contact name
                      title: Text(
                        contacts[index]['name']!,

                        style: const TextStyle(
                          color: Colors.redAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      // Contact phone number
                      subtitle: Text(
                        contacts[index]['phone']!,
                      ),

                      // Phone icon on right side
                      trailing: const Icon(
                        Icons.phone,
                        color: Colors.blue,
                        size: 30,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}