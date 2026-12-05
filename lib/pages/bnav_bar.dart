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
        backgroundColor: const Color.fromARGB(255, 235, 200, 212),
        elevation: 10,
        foregroundColor: const Color.fromARGB(255, 165, 17, 17),
      ),

      drawer: Drawer(),

      bottomNavigationBar: BottomNavigationBar(
      items:[ 
      BottomNavigationBarItem(icon:Icon(Icons.home),label: "Home"),
      BottomNavigationBarItem(icon:Icon(Icons.favorite),label: "Favourite"),
      BottomNavigationBarItem(icon:Icon(Icons.account_circle),label: "Account"),], 

      selectedItemColor: Colors.deepOrange,

      currentIndex: _currentIndx ,
      
      onTap: onItemTapped, // take the index and sent it to onItemTapped
      ),


    body: bodyOptions[_currentIndx],
    );
  }
}