import 'package:flutter/material.dart';

class MentorRequestPage extends StatelessWidget {
  const MentorRequestPage({super.key});

  final List<Map<String, String>> mentors = const [
    {
      'name': 'Anita Rao',
      'expertise': 'Web Development',
      'image': 'assets/mentor1.png',
    },
    {
      'name': 'Ravi Kumar',
      'expertise': 'Mobile App Development',
      'image': 'assets/mentor2.png',
    },
    {
      'name': 'Sonal Patel',
      'expertise': 'Data Science',
      'image': 'assets/mentor3.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Request a Mentor')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: mentors.length,
        itemBuilder: (context, index) {
          final mentor = mentors[index];
          return Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: AssetImage(mentor['image'] ?? ''),
                radius: 28,
              ),
              title: Text(mentor['name'] ?? ''),
              subtitle: Text('Expert in ${mentor['expertise']}'),
              trailing: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Request sent to ${mentor['name']}!'),
                      backgroundColor: Colors.deepPurple,
                    ),
                  );
                },
                child: const Text('Request'),
              ),
            ),
          );
        },
      ),
    );
  }
}
