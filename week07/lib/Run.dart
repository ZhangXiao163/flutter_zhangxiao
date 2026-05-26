mixin Run {
  void run() {
    print("run fast");
  }
}
mixin Jump {
  void jump() {
    print("jump high");
  }
}

class Character {
  String? name;

  Character(this.name);
}

class Hero extends Character with Run, Jump {
  Hero(super.name);

  void introduce() {
    print("name is $name");
    run();
    jump();
  }
}

void main() {
  var hero = Hero("super man");
  hero.introduce();
}
