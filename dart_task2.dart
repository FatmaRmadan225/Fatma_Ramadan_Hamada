import 'dart:io';

void main() {
  List<String> studentNames = [];
  List<List<double>> studentGrades = [];

  // Ask for number of students
  int numberOfStudents = 0;

  while (true) {
    try {
      stdout.write("Enter number of students: ");
      numberOfStudents = int.parse(stdin.readLineSync()!);

      if (numberOfStudents <= 0) {
        print("Please enter a positive number.");
        continue;
      }

      break;
    } catch (e) {
      print("Invalid input. Please enter a valid integer.");
    }
  }

  // Collect student data
  for (int i = 0; i < numberOfStudents; i++) {
    print("\nStudent ${i + 1}");

    // Student name
    String name = "";
    while (true) {
      stdout.write("Enter student name: ");
      name = stdin.readLineSync()!.trim();

      if (name.isEmpty) {
        print("Name cannot be empty.");
      } else {
        break;
      }
    }

    int numberOfSubjects = 0;

    while (true) {
      try {
        stdout.write("Enter number of subjects: ");
        numberOfSubjects = int.parse(stdin.readLineSync()!);

        if (numberOfSubjects <= 0) {
          print("Please enter a positive number.");
          continue;
        }

        break;
      } catch (e) {
        print("Invalid input. Please enter a valid integer.");
      }
    }

    List<double> grades = [];

    for (int j = 0; j < numberOfSubjects; j++) {
      while (true) {
        try {
          stdout.write("Enter grade for subject ${j + 1}: ");
          double grade = double.parse(stdin.readLineSync()!);

          if (grade < 0 || grade > 100) {
            print("Grade must be between 0 and 100.");
            continue;
          }

          grades.add(grade);
          break;
        } catch (e) {
          print("Invalid input. Please enter a valid number.");
        }
      }
    }

    studentNames.add(name);
    studentGrades.add(grades);
  }

  while (true) {
    print("\n===== MENU =====");
    print("1. Show All Results");
    print("2. Search Student");
    print("3. Exit");

    stdout.write("Choose an option: ");
    String choice = stdin.readLineSync() ?? "";

    switch (choice) {
      case '1':
        print("\n===== STUDENT RESULTS =====");

        for (int i = 0; i < studentNames.length; i++) {
          double average = calculateAverage(studentGrades[i]);

          print("Name: ${studentNames[i].toUpperCase()}");
          print("Average: ${average.toStringAsFixed(2)}");
          print("Letter Grade: ${getLetterGrade(average)}");
          print("----------------------");
        }
        break;

      case '2':
        stdout.write("Enter student name to search: ");
        String searchName = stdin.readLineSync()!.trim();

        bool found = false;

        for (int i = 0; i < studentNames.length; i++) {
          if (studentNames[i].toLowerCase() ==
              searchName.toLowerCase()) {
            double average = calculateAverage(studentGrades[i]);

            print(
                "${studentNames[i]}'s average grade is: ${average.round()}");

            found = true;
            break;
          }
        }

        if (!found) {
          print("Student not found.");
        }

        break;

      case '3':
        print("Program terminated.");
        return;

      default:
        print("Invalid option. Please choose 1, 2, or 3.");
    }
  }
}

double calculateAverage(List<double> grades) {
  double sum = 0;

  for (double grade in grades) {
    sum += grade;
  }

  return sum / grades.length;
}

String getLetterGrade(double average) {
  if (average >= 90) {
    return 'A';
  } else if (average >= 75) {
    return 'B';
  } else if (average >= 50) {
    return 'C';
  } else {
    return 'F';
  }
}