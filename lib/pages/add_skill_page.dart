import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddSkillPage extends StatefulWidget {
  const AddSkillPage({super.key});

  @override
  State<AddSkillPage> createState() => _AddSkillPageState();
}

class _AddSkillPageState extends State<AddSkillPage> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final categoryController = TextEditingController();
  bool isLoading = false;

  void _saveSkill() async {
    if (titleController.text.isEmpty || descriptionController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("All fields required")),
      );
      return;
    }

    setState(() => isLoading = true);

    final user = FirebaseAuth.instance.currentUser;
    final userDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user!.uid)
        .get();

    await FirebaseFirestore.instance.collection('skills').add({
      'title': titleController.text.trim(),
      'description': descriptionController.text.trim(),
      'category': categoryController.text.trim(),
      'mentorId': user.uid,
      'mentorName': userDoc['name'],
      'createdAt': DateTime.now(),
    });

    setState(() => isLoading = false);

    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Skill Added Successfully!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Skill")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
                controller: titleController,
                decoration: InputDecoration(labelText: "Skill Title")),
            TextField(
                controller: categoryController,
                decoration: InputDecoration(labelText: "Category")),
            TextField(
                controller: descriptionController,
                maxLines: 3,
                decoration: InputDecoration(labelText: "Description")),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: isLoading ? null : _saveSkill,
              child:
                  isLoading ? CircularProgressIndicator() : Text("Save Skill"),
            )
          ],
        ),
      ),
    );
  }
}
