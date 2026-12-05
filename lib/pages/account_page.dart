import 'package:flutter/material.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});


  @override
  Widget build(BuildContext context) {
    return  Column(
      children: [
       Image.asset("assets/images/account page.png",height: MediaQuery.of(context).size.height*.25,width: MediaQuery.of(context).size.width,)
      ],
    );
  }
}