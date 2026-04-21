class User {
  String? name;

  User(this.name) {
    print("user do  constructor");
  }
}

class PremiumUser extends User {
  late int level;

  PremiumUser(String name, this.level) :super(name) {
    print("PremiumUser do  constructor");

  }
}

void main() {
  var user = PremiumUser("zhangxiao", 2);
  print("${user.name}  ${user.level}");
}