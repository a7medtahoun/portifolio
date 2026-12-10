import 'package:flutter/material.dart';
import '../models/course_track.dart';

class SoftwareTracks {
  SoftwareTracks._();

  static const List<CourseTrack> all = [
    CourseTrack(
      title: 'الأساسيات',
      icon: Icons.foundation_rounded,
      courses: [
        Course('01', 'Programming Foundations'),
        Course('03', 'C++ Level 1'),
        Course('06', 'C++ Level 2'),
        Course('09', 'Foundations Level 2'),
      ],
    ),
    CourseTrack(
      title: 'الخوارزميات',
      icon: Icons.psychology_rounded,
      courses: [
        Course('02', 'Algorithms Level 1'),
        Course('04', 'Level 1 Solutions'),
        Course('05', 'Algorithms Level 2'),
        Course('07', 'Algorithms Level 3'),
        Course('08', 'Algorithms Level 4'),
        Course('13', 'Algorithms Level 5'),
        Course('23', 'Algorithms Level 6'),
      ],
    ),
    CourseTrack(
      title: 'OOP وهياكل البيانات',
      icon: Icons.account_tree_rounded,
      courses: [
        Course('10', 'OOP Concepts'),
        Course('11', 'OOP Applications'),
        Course('12', 'Data Structures Level 1'),
        Course('16', 'OOP in C#'),
        Course('22', 'Data Structures Level 2'),
      ],
    ),
    CourseTrack(
      title: 'سي شارب',
      icon: Icons.code_rounded,
      courses: [
        Course('14', 'C# Level 1'),
        Course('20', 'C# Level 2'),
        Course('24', 'Windows Services'),
      ],
    ),
    CourseTrack(
      title: 'قواعد البيانات',
      icon: Icons.storage_rounded,
      courses: [
        Course('15', 'Database SQL Level 1'),
        Course('17', 'Database SQL Projects'),
        Course('18', 'ADO.NET'),
        Course('21', 'T-SQL Level 2'),
      ],
    ),
    CourseTrack(
      title: 'مشروع وأدوات',
      icon: Icons.rocket_launch_rounded,
      courses: [
        Course('19', 'Full Project DVLD'),
        Course('25', 'Git & GitHub'),
      ],
    ),
  ];
}