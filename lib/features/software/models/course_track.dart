import 'package:flutter/material.dart';

class Course {
  const Course(this.number, this.name);

  final String number;
  final String name;
}

class CourseTrack {
  const CourseTrack({
    required this.title,
    required this.icon,
    required this.courses,
  });

  final String title;
  final IconData icon;
  final List<Course> courses;
}