class Libraryuser {
  String? name;
  late int _borrowCount;

  void setName(String name) {
    this.name = name;
  }

  String? getName() {
    return name;
  }

  void setBorrowCount(int count) {
    _borrowCount = count;
  }

  int getBorrowCount() {
    return _borrowCount;
  }

  void showInfo() {
    print("hello  my name is $name and I  borrowed  $_borrowCount books");
  }

  void canBorrow([int maxBooks = 3]) {
    if (_borrowCount < maxBooks) {
      print("student $name can borrow books");
    } else {
      print("student $name can not borrow books");
    }
  }
}

void main() {
  var user1 = Libraryuser()
    ..setName("KIM")
    ..setBorrowCount(2)
    ..showInfo();
  user1.canBorrow();
  var user2 = Libraryuser()
    ..setName("LEE")
    ..setBorrowCount(3)
    ..showInfo();
  user2.canBorrow();
}
