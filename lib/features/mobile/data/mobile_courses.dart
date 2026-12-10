import '../models/mobile_course.dart';

class MobileCourses {
  MobileCourses._();

  static const List<MobileCourse> all = [
    MobileCourse(
      title: 'Mobile App Development',
      platform: 'Udemy',
      instructor: 'عبد الله ياسين',
    ),
    MobileCourse(
      title: 'Dart & Flutter',
      platform: 'ROUTE Academy',
      tags: ['7 محاضرات Dart', '22 محاضرة Flutter'],
    ),
  ];
}