// Dart 
 
//Flutter
import 'package:flutter/material.dart';
// other packag
//-----
//local imports
import 'pages/bnav_bar.dart';

void main() {
  // WidgetsFlutterBinding.ensureInitialized();
  // SystemChrome.setPreferredOrientations([
  //   DeviceOrientation.portraitUp,
  //   DeviceOrientation.portraitUp]);
    runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
  return  MaterialApp(
  title: 'Flutter Demo',
  theme: ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color.fromARGB(255, 211, 133, 109),
      primary: const Color.fromARGB(255, 254, 147, 114),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color.fromARGB(255, 231, 169, 122),
      foregroundColor: Color.fromARGB(255, 1, 1, 1), // لون الأيقونة والنص (FOODAK)
      elevation: 0,
    ),
    // -------------------------------
    dividerTheme: DividerThemeData(
      thickness: 2,
      indent: 20,
      endIndent: 20,
    ),
    //-----------------------------
    listTileTheme: ListTileThemeData(
      iconColor: Colors.blueAccent,
      //--------------------
    ),
    //-----------------------
    fontFamily: 'PlusJakartaSans'
    
  ),
  home: NavBar(),
);
  }
}
 