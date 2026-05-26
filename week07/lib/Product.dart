class Product {
  String? name;

  Product(String this.name){
    print("create product $name");
  }

  Product.event() {
    name = "sale product";
    print("create product $name");
  }
}

void main() {
  var product1 = Product("product1");
  var product2 = Product.event();
}
