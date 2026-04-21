class Employee {
  String? name;

  late int basePay;

  Employee(this.name, this.basePay);

  int calculatePay() {
    return basePay;
  }
}

class SalesEmployee extends Employee {
  late int bonus;

  SalesEmployee(super.name, super.basePay, this.bonus);

  @override
  int calculatePay() {
    return super.calculatePay() + bonus;
  }

  void printSalary() {
    print("my name is $name my calculatePay is ${calculatePay()}");
  }

}

void main() {
  var emp1 = SalesEmployee("LEE", 200, 50);
  emp1.printSalary();
  var emp2 = SalesEmployee("kim", 200, 120);
  emp2.printSalary();

}
