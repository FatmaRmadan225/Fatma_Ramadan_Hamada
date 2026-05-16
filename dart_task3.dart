void main() {

  Set<String> students = {};


  addStudent(students, "Ahmed");
  addStudent(students, "Sara");
  addStudent(students, "Ali");
  addStudent(students, "Ahmed");

  print("Students using recursion:");
  printStudents(students.toList(), 0);

  print("\nStudents using lambda expression:");
  students.forEach((student) => print(student));

  Set<String> newStudents = {"Mona", "Youssef"};

  Set<String> allStudents = {
    ...students,
    ...newStudents,
  };

  print("\nAll students after merge:");
  allStudents.forEach((student) => print(student));

  Map<String, List<Map<String, dynamic>>> studentCourses = {};

  addCourse(
    studentCourses,
    studentName: "Ahmed",
    courseName: "Math",
    grade: 90,
  );

  addCourse(
    studentCourses,
    studentName: "Ahmed",
    courseName: "Science",
    grade: 80,
  );

  addCourse(
    studentCourses,
    studentName: "Sara",
    courseName: "English",
    grade: 95,
  );
  addCourse(
    studentCourses,
    studentName: "Ali",
    courseName: "Physics",
  );

  print("\nStudent Courses:");
  print(studentCourses);

  print("\nAverage Grades:");

  print(
    "Ahmed Average: ${averageGrade(studentCourses, "Ahmed").toStringAsFixed(2)}",
  );

  print(
    "Sara Average: ${averageGrade(studentCourses, "Sara").toStringAsFixed(2)}",
  );

  print(
    "Ali Average: ${averageGrade(studentCourses, "Ali").toStringAsFixed(2)}",
  );
}

void addStudent(Set<String> students, String name) {
  students.add(name);
}

void printStudents(List<String> students, int index) {
  if (index >= students.length) {
    return;
  }

  print(students[index]);

  printStudents(students, index + 1);
}

void addCourse(
  Map<String, List<Map<String, dynamic>>> studentCourses, {
  required String studentName,
  required String courseName,
  double grade = 0,
}) {
  studentCourses.putIfAbsent(studentName, () => []);

  studentCourses[studentName]!.add({
    "course": courseName,
    "grade": grade,
  });
}
double averageGrade(
  Map<String, List<Map<String, dynamic>>> studentCourses,
  String studentName,
) {
  if (!studentCourses.containsKey(studentName)) {
    return 0;
  }

  List<Map<String, dynamic>> courses = studentCourses[studentName]!;

  if (courses.isEmpty) {
    return 0;
  }

  double total = courses.fold(
    0,
    (sum, course) => sum + course["grade"],
  );

  return total / courses.length;
}