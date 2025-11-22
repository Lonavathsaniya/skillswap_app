import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class SkillDetailPage extends StatelessWidget {
  final String skillId;
  const SkillDetailPage({super.key, required this.skillId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Course Details")),
      body: FutureBuilder(
        future:
            FirebaseFirestore.instance.collection("courses").doc(skillId).get(),
        builder: (context, snapshot) {
          if (!snapshot.hasData)
            return const Center(child: CircularProgressIndicator());

          final course = snapshot.data!;
          final image = (course['imageUrl'] ?? "").isEmpty
              ? "https://cdn-icons-png.flaticon.com/512/3135/3135715.png"
              : course['imageUrl'];

          return Padding(
            padding: const EdgeInsets.all(16),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(image,
                    height: 200, width: double.infinity, fit: BoxFit.cover),
              ),
              const SizedBox(height: 20),
              Text(course['title'],
                  style: const TextStyle(
                      fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text(course['description'], style: const TextStyle(fontSize: 18)),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Text("Enroll"),
                ),
              )
            ]),
          );
        },
      ),
    );
  }
}
