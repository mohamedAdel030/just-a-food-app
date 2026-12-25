import 'package:flutter/material.dart';
import 'home_page.dart';
import 'favourite_page.dart';
import 'account_page.dart';
class NavBar extends StatefulWidget {
  const NavBar({super.key});
  @override
  State<NavBar> createState() => _NavBarState();
}

List<Widget> bodyOptions =const [
HomePage(),
FavouritePage(),
AccountPage()
];

class _NavBarState extends State<NavBar> {
    int _currentIndx=0;

    void onItemTapped(int newindex){
      setState(() {
         _currentIndx = newindex;
      });
   
    }
  @override
  Widget build(BuildContext context) {
  

    return Scaffold(
      appBar: AppBar(
        title: Title(color: Colors.deepOrange, child: Text("FOODAK")),
      ),

      drawer: Drawer(),

      bottomNavigationBar: BottomNavigationBar(
      items:[ 
      BottomNavigationBarItem(icon:Icon(Icons.home),label: "Home"),
      BottomNavigationBarItem(icon:Icon(Icons.favorite),label: "Favourite"),
      BottomNavigationBarItem(icon:Icon(Icons.account_circle),label: "Account"),], 

      selectedItemColor: Theme.of(context).primaryColor,

      currentIndex: _currentIndx ,
      
      onTap: onItemTapped, // take the index and sent it to onItemTapped
      ),


    body: SafeArea(child: bodyOptions[_currentIndx]) 
    );
  }
}