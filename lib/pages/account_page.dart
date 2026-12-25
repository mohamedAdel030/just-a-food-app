import 'package:flutter/material.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});


 Widget _buildStatCard(BuildContext context,{
  required String count,
  required String label,
  Color? accentColor,
  double size = 90,
}) {
  return Container(
    width: size+10,
    height: size+30,
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(
        color: Colors.grey.withOpacity(0.12),
        width: 1,
      ),
      boxShadow: [
        BoxShadow(
          color: (accentColor ?? Colors.black).withOpacity(0.14),
          blurRadius: 18,
          spreadRadius: 1,
          offset: const Offset(0, 8),
        ),
      ],
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.max,
      children: [
        Text(
          count,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            color: Theme.of(context).primaryColor
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    ),
  );
}

  @override
  Widget build(BuildContext context) {
      final isLandScape = MediaQuery.of(context).orientation== Orientation.landscape;
      
      final nameText =Text("Mohamed Adel",style:Theme.of(context).textTheme.headlineMedium);

    return  ListView(
      children: [
      
      
        if(!isLandScape) ...[
      //-----------------------
           Container(
          height: 180,
        decoration: BoxDecoration(
          border: BoxBorder.all(color: Colors.red,width: 10),
          shape: BoxShape.circle,
          image: DecorationImage(image: AssetImage("assets/images/account page.png",))
        )),
      //-----------------------
        SizedBox(height: 10,),
      // ----------------------
        nameText,
      //-----------------------
        SizedBox(height: 10,),
      // ----------------------
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildStatCard(context,count: "50", label: "Orders"),

            _buildStatCard(context,count: "50", label: "Vouchers"),
          ],
        ),
        ]
        else ...[
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
        Column(children: [Container(
          height: 170,
          width: 170,
        decoration: BoxDecoration(
          border: BoxBorder.all(color: Colors.red,width: 10),
          shape: BoxShape.circle,
          image: DecorationImage(image: AssetImage("assets/images/account page.png",))
        )),
           nameText, 
          ],),
          
            _buildStatCard(context,count: "50", label: "Orders"),

            _buildStatCard(context,count: "50", label: "Vouchers"),
          
      ],)
        ],
       
     
        
        
        //----------------------------
        const SizedBox(height: 5,),
        //----------------------------
        ListTile(
          title: Text("Past Orders"),
          leading: Icon(Icons.shopping_cart_outlined,size: 30,),
          subtitle: Text("data"),
          trailing: Icon(Icons.chevron_right),
        )

       ],
    );
  }
}