class Persion {
  String? name;
  Persion(String this.name);

  void hello() {
    print("Hello I am $name");
  }
}

class Student extends Persion {
  late  int studentId;

  Student(super.name);
  @override
  void hello() {
    print("hello I am ${super.name} studentId is  $studentId");
  }

  void study(String project) {
    print("${super.name} is studying $project");
  }
}

void main() {
  var student = Student("zhangxiao")
    ..studentId = 20242032
    ..hello();
  student.study("flutter");
}
