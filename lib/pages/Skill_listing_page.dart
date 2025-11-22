import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SkillListingPage extends StatelessWidget {
  const SkillListingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Available Skills")),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection('skills')
            .orderBy('createdAt', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData)
            return Center(child: CircularProgressIndicator());

          final skills = snapshot.data!.docs;

          return ListView.builder(
            itemCount: skills.length,
            itemBuilder: (context, index) {
              final skill = skills[index];
              return ListTile(
                title: Text(skill['title']),
                subtitle: Text(
                    "Mentor: ${skill['mentorName']} | Category: ${skill['category']}"),
                trailing: Icon(Icons.arrow_forward),
              );
            },
          );
        },
      ),
    );
  }
}
