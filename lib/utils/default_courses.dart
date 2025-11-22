import 'package:cloud_firestore/cloud_firestore.dart';

class DefaultCourseInitializer {
  static final List<Map<String, dynamic>> defaultCourses = [
    {
      "title": "C Programming",
      "description": "Fundamentals of C programming",
      "imageUrl": "https://cdn-icons-png.flaticon.com/512/6132/6132222.png"
    },
    {
      "title": "Java Development",
      "description": "Object-oriented programming with Java",
      "imageUrl": "https://cdn-icons-png.flaticon.com/512/226/226777.png"
    },
    {
      "title": "Python Basics",
      "description": "Beginner-friendly Python programming",
      "imageUrl": "https://cdn-icons-png.flaticon.com/512/5968/5968350.png"
    },
    {
      "title": "Operating System",
      "description": "Learn OS Concepts and Architecture",
      "imageUrl": "https://cdn-icons-png.flaticon.com/512/906/906341.png"
    },
    {
      "title": "Flutter App Development",
      "description": "Build mobile apps using Flutter",
      "imageUrl": "https://cdn-icons-png.flaticon.com/512/5968/5968764.png"
    },
  ];

  static Future<void> insertDefaultCourses() async {
    final existing =
        await FirebaseFirestore.instance.collection("courses").get();
    if (existing.docs.isEmpty) {
      for (var course in defaultCourses) {
        FirebaseFirestore.instance.collection("courses").add(
            {...course, "timestamp": DateTime.now(), "createdBy": "system"});
      }
    }
  }
}
