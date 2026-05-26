class Employee {
  String? name;

  Employee(String this.name) {
    print("create employee $name");
  }

  Employee.newEvent() : this("karina");
}

void main() {
  var emp1 = Employee("winter");



  var emp2 = Employee.newEvent();
}
