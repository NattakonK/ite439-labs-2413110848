class Product{
  //fields
  final String id;
  final String name;
  final double price;
  final int stock;

  //constructor
  Product({
    required this.id,
    required this.name,
    required this.price,
    this.stock = 0,
  }); 

  String shippingLabel(){
    return price >= 1000 ? 'ส่งฟรี' : 'ค่าส่ง 50 บาท';
  }

  @override
  String toString() => 'Product($id) $name ${price.toStringAsFixed(2)} บาท';

  //getter method
  bool get isInStock => stock > 0;
  String get priceWithVat => (price * 1.07).toStringAsFixed(2);

} //end of class Product

class Book extends Product{

  final String author;
  
  Book({
    required super.id,
    required super.name,
    required super.price,
    super.stock,
    required this.author,
  });

  @override
  String toString() => 'ส่งฟรีทุกกรณี';

}//end of class Book

void main(){
  final mouse = Product(id: 'p1', name: 'Lenovo', price: 590);
  final laptop = Product(id: 'p2', name: 'Asus', price: 32900, stock: 5);
  print(mouse.name);
  print(laptop.price);
  print(mouse.stock);
  //เรียกใช้ method toString()
  print(mouse);
  print(laptop.shippingLabel());
  //เรียกใช้ metter
  print(mouse.isInStock);
  print(laptop.priceWithVat);
  //กำหนด object ของ class Book
  final book = Book(id: 'b1', name: 'เรียน Flutter ง่ายนิดเดียว', price: 450, stock: 3, author: 'Nathakorn');

  print(book.isInStock);
  final cart = <Product>[mouse, laptop, book];
  for (final item in cart){
    print('${item.name} ${item.shippingLabel()}');
  }
}//end of main() method