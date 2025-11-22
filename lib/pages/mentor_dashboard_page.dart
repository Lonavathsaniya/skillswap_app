import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MentorDashboardPage extends StatefulWidget {
  const MentorDashboardPage({super.key});

  @override
  State<MentorDashboardPage> createState() => _MentorDashboardPageState();
}

class _MentorDashboardPageState extends State<MentorDashboardPage> {
  final uid = FirebaseAuth.instance.currentUser?.uid;
  final titleCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  final imgCtrl = TextEditingController();

  void _addCourse() async {
    await FirebaseFirestore.instance.collection("courses").add({
      "title": titleCtrl.text.trim(),
      "description": descCtrl.text.trim(),
      "imageUrl": imgCtrl.text.trim(),
      "createdBy": uid,
      "timestamp": DateTime.now(),
    });

    titleCtrl.clear();
    descCtrl.clear();
    imgCtrl.clear();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mentor Dashboard")),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text("Add Course"),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                    controller: titleCtrl,
                    decoration:
                        const InputDecoration(labelText: "Course Title")),
                TextField(
                    controller: descCtrl,
                    decoration:
                        const InputDecoration(labelText: "Description")),
                TextField(
                    controller: imgCtrl,
                    decoration: const InputDecoration(labelText: "Image URL")),
              ],
            ),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Cancel")),
              ElevatedButton(onPressed: _addCourse, child: const Text("Add")),
            ],
          ),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}
