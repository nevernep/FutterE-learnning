import 'lesson.dart';

class Course {
  final String id;
  final String title;
  final String subtitle;
  final String description;
  final String thumbnailUrl;
  final List<Lesson> lessons;

  Course({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.thumbnailUrl,
    required this.lessons,
  });

  /// สร้างจาก Firestore Document
  factory Course.fromDoc(String id, Map<String, dynamic> data) {
    final rawLessons = (data['lessons'] as List<dynamic>?) ?? [];
    final lessons = rawLessons
        .map((e) => Lesson.fromMap(Map<String, dynamic>.from(e)))
        .toList();

    return Course(
      id: id,
      title: data['title'] ?? '',
      subtitle: data['subtitle'] ?? '',
      description: data['description'] ?? '',
      thumbnailUrl: data['thumbnailUrl'] ?? '',
      lessons: lessons,
    );
  }

  /// แปลงเป็น Map (สำหรับบันทึก Firestore)
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'subtitle': subtitle,
      'description': description,
      'thumbnailUrl': thumbnailUrl,
      'lessons': lessons.map((l) => l.toMap()).toList(),
    };
  }
}
