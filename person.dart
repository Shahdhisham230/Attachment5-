
class Person {
  String name;
  String address;

  Person({required this.name, required this.address});

  @override
  String toString() {
    return 'Person{name: $name, address: $address}';
  }
}

class Student extends Person {
  int numCourses = 0;
  List<String> courses = [];
  List<int> grades = [];

  Student(String name, String address)
      : super(name: name, address: address);

  void addCourseGrade(String course, int grade) {
    courses.add(course);
    grades.add(grade);
    numCourses++;
  }

  void printGrades() {
    for (int i = 0; i < courses.length; i++) {
      print('Course: ${courses[i]}, Grade: ${grades[i]}');
    }
  }

  double getAverageGrade() {
    if (numCourses == 0) {
      return 0.0;
    }

    int sum = 0;

    for (int grade in grades) {
      sum += grade;
    }

    return sum / numCourses;
  }

  @override
  String toString() {
    return "${super.toString()}, Courses: $numCourses";
  }
}

class Teacher extends Person {
  int numCourses = 0;
  List<String> courses = [];

  Teacher(String name, String address)
      : super(name: name, address: address);

  bool addCourse(String course) {
    if (courses.contains(course)) {
      return false;
    }

    courses.add(course);
    numCourses++;

    return true;
  }

  bool removeCourse(String course) {
    if (!courses.contains(course)) {
      return false;
    }

    courses.remove(course);
    numCourses--;

    return true;
  }
}
