import 'package:flutter/material.dart';
import '../../models/course.dart';
import 'lesson_player_screen.dart';


class CourseDetailScreen extends StatelessWidget {
final Course course;
CourseDetailScreen({required this.course});


@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: Text(course.title)),
body: ListView(
padding: EdgeInsets.all(16),
children: [
if (course.thumbnailUrl.isNotEmpty)
Image.network(course.thumbnailUrl, height: 200, fit: BoxFit.cover),
SizedBox(height: 12),
Text(course.subtitle, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
SizedBox(height: 8),
Text(course.description),
Divider(),
...course.lessons.map((lesson) => ListTile(
leading: Icon(lesson.type == 'video' ? Icons.play_circle : Icons.article),
title: Text(lesson.title),
subtitle: Text('${lesson.durationSeconds} sec'),
onTap: () => Navigator.of(context).push(MaterialPageRoute(
builder: (_) => LessonPlayerScreen(lesson: lesson, courseId: course.id),
)),
))
],
),
);
}
}