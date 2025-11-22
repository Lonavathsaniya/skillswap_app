class Skill {
  final String title;
  final String description;
  final String category;
  final String mentorId;
  final String mentorName;

  Skill({
    required this.title,
    required this.description,
    required this.category,
    required this.mentorId,
    required this.mentorName,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'category': category,
      'mentorId': mentorId,
      'mentorName': mentorName,
      'createdAt': DateTime.now(),
    };
  }
}
