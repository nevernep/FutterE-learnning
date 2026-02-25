import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/course_service.dart';
import '../../models/course.dart';
import 'course_detail_screen.dart';


class CourseListScreen extends StatelessWidget {
@override
Widget build(BuildContext context) {
final courseService = Provider.of<CourseService>(context, listen: false);
return Scaffold(
appBar: AppBar(title: Text('Courses')),
body: StreamBuilder<List<Course>>(
stream: courseService.streamCourses(),
builder: (ctx, snapshot) {
if (snapshot.connectionState == ConnectionState.waiting) {
return Center(child: CircularProgressIndicator());
}
if (!snapshot.hasData || snapshot.data!.isEmpty) {
return Center(child: Text('No courses available'));
}
final courses = snapshot.data!;
return ListView.builder(
itemCount: courses.length,
itemBuilder: (ctx, i) => ListTile(
leading: courses[i].thumbnailUrl.isEmpty ? Icon(Icons.book) : Image.network(courses[i].thumbnailUrl),
title: Text(courses[i].title),
subtitle: Text(courses[i].subtitle),
onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => CourseDetailScreen(course: courses[i]))),
),
);
},
),
);
}
}