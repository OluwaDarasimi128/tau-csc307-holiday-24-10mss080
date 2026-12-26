/// A course stores its title, credit units and letter grade.
class Course {
  const Course({
    required this.name,
    required this.credits,
    required this.grade,
  });

  final String name;
  final int credits;
  final String grade;

  // Common Nigerian 5-point scale; change this map if your school differs.
  static const gradePoints = <String, int>{
    'A': 5,
    'B': 4,
    'C': 3,
    'D': 2,
    'E': 1,
    'F': 0,
  };

  int get qualityPoints => credits * gradePoints[grade]!;
}

class GpaCalculator {
  static int credits(Iterable<Course> courses) =>
      courses.fold(0, (sum, course) => sum + course.credits);

  static int qualityPoints(Iterable<Course> courses) =>
      courses.fold(0, (sum, course) => sum + course.qualityPoints);

  static double? calculate(Iterable<Course> courses) {
    final totalCredits = credits(courses);
    return totalCredits == 0 ? null : qualityPoints(courses) / totalCredits;
  }
}
