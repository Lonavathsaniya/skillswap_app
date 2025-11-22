import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'skill_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final uid = FirebaseAuth.instance.currentUser?.uid;
  String? userRole;

  final titleCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  final imgCtrl = TextEditingController();
  String searchQuery = "";

  final defaultImage =
      "https://cdn-icons-png.flaticon.com/512/3135/3135715.png";

  @override
  void initState() {
    super.initState();
    _getRole();
  }

  Future<void> _getRole() async {
    final doc =
        await FirebaseFirestore.instance.collection("users").doc(uid).get();
    setState(() => userRole = doc['role']);
  }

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

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Course"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
                controller: titleCtrl,
                decoration: const InputDecoration(labelText: "Title")),
            TextField(
                controller: descCtrl,
                decoration: const InputDecoration(labelText: "Description")),
            TextField(
                controller: imgCtrl,
                decoration:
                    const InputDecoration(labelText: "Image URL (optional)")),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel")),
          ElevatedButton(onPressed: _addCourse, child: const Text("Add")),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SkillSwap"),
        actions: [
          if (userRole == "Mentor")
            IconButton(
              icon: const Icon(Icons.dashboard),
              onPressed: () =>
                  Navigator.pushNamed(context, "/mentor_dashboard"),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: "Search courses...",
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onChanged: (value) =>
                  setState(() => searchQuery = value.toLowerCase()),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection("courses")
                    .orderBy("timestamp", descending: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData)
                    return const Center(child: CircularProgressIndicator());

                  final filtered = snapshot.data!.docs.where((doc) {
                    return doc['title'].toLowerCase().contains(searchQuery);
                  }).toList();

                  return ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (context, i) {
                      final data = filtered[i];
                      final image = (data['imageUrl'] ?? "").isEmpty
                          ? defaultImage
                          : data['imageUrl'];

                      return Card(
                        child: ListTile(
                          leading: Image.network(image,
                              width: 50, height: 50, fit: BoxFit.cover),
                          title: Text(data['title']),
                          subtitle: Text(data['description']),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) =>
                                      SkillDetailPage(skillId: data.id)),
                            );
                          },
                        ),
                      );
                    },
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
