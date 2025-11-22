import 'package:flutter/material.dart';

class MentorProfilePage extends StatelessWidget {
  final String title;
  final String description;
  final String mentorName;

  const MentorProfilePage({
    super.key,
    required this.title,
    required this.description,
    required this.mentorName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(mentorName)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage(
                  'assets/mentor_avatar.png'), // optional local asset
            ),
            const SizedBox(height: 20),
            Text("Skill: $title",
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(description, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            const Divider(),
            const Text("Contact",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),
            const Text("Email: mentor@example.com"),
            const Text("Phone: +91 98765 43210"),
          ],
        ),
      ),
    );
  }
}
