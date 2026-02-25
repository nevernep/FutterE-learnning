class Lesson {
  final String id;
  final String title;
  final String type; // 'video' หรือ 'article'
  final String contentUrl; // link วิดีโอ หรือ เนื้อหา text
  final int durationSeconds;

  Lesson({
    required this.id,
    required this.title,
    required this.type,
    required this.contentUrl,
    required this.durationSeconds,
  });

  /// สร้างจาก Map (Firestore)
  factory Lesson.fromMap(Map<String, dynamic> data) {
    return Lesson(
      id: data['id'] ?? '',
      title: data['title'] ?? '',
      type: data['type'] ?? 'video',
      contentUrl: data['contentUrl'] ?? '',
      durationSeconds: data['durationSeconds'] is int
          ? data['durationSeconds']
          : int.tryParse(data['durationSeconds'].toString()) ?? 0,
    );
  }

  /// แปลงกลับเป็น Map (เก็บเข้า Firestore)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'type': type,
      'contentUrl': contentUrl,
      'durationSeconds': durationSeconds,
    };
  }
}
