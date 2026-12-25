
class Meal {
  final String _name;
  double _price;
  bool _isFavourite;
  Meal._internal(this._name, this._price,this._isFavourite);
//----------------------------------------------------------------------------------------
  factory Meal({required String name, required double price , bool isFavourite=false}) {
    if (name.trim().isEmpty) {
      throw ArgumentError("Meal name cannot be empty");
    }
    if (price <= 0) {
      throw ArgumentError("can't make the price 0 or negative");
    }
    return Meal._internal(name.trim(), price,isFavourite);
  }
//-------------------------------
  String get name => _name;
  double get price => _price;
//-------------------------------
  set price(double newPrice) {
    if (newPrice <= 0) {
      throw ArgumentError("can't make the price 0 or negative");
    }
    _price = newPrice;
  }
//-------------------------------
  String getPath() {
    return "assets/images/meals/$_name.jpeg";
  }
//---------------------------------
  bool get isFavourite => _isFavourite;
  void switchFavourite (){
   _isFavourite=!_isFavourite;
  }
}




 List<Meal> menuMeals = [
  Meal(name: "Zinger Sandwich", price: 170,isFavourite: true),
  Meal(name: "Crispy Chicken", price: 380,isFavourite: true),
  Meal(name: "Family Saver Box", price: 520,isFavourite: true),
  Meal(name: "Kids Mini Burger", price: 130),
  Meal(name: "Signature Burger", price: 210),
  Meal(name: "Twister Wrap Sandwich", price: 145),
];

List <Meal> favouritMeals =[
  Meal(name: "Zinger Sandwich", price: 170),
  Meal(name: "Crispy Chicken", price: 380),
  Meal(name: "Family Saver Box", price: 520),
    Meal(name: "Zinger Sandwich", price: 170),
  Meal(name: "Crispy Chicken", price: 380),
  Meal(name: "Family Saver Box", price: 520),
    Meal(name: "Zinger Sandwich", price: 170),
  Meal(name: "Crispy Chicken", price: 380),
  Meal(name: "Family Saver Box", price: 520),
];
