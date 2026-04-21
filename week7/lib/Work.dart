abstract class Worker {
  void work();
}

class Developer  implements Worker {
  @override
  void work() {
    // TODO: implement work
    print("developer is programming");
  }
}

class Designer implements Worker {
  @override
  void work() {
    // TODO: implement work
    print("Designer is designing");
  }
}

void main() {
  var dev = Developer();
  dev.work();
  var des = Designer();
  des.work();
}
