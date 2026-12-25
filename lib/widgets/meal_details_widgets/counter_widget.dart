import 'package:flutter/material.dart';

class MealCounter extends StatefulWidget {
  final  ValueNotifier<int> quantityNotifier;
  const MealCounter({super.key,required this.quantityNotifier});
  @override
  State<MealCounter> createState() => _MealCounterState();
}

class _MealCounterState extends State<MealCounter> {
  

  // @override
  // void initState() {
  //   super.initState();
  //   counter = ;
  // }

  void increaseCounter() {
    setState(() {
      widget.quantityNotifier.value++;
    });
  }

  void decreaseCounter() {
    setState(() {
      widget.quantityNotifier.value= widget.quantityNotifier.value>1
      ?widget.quantityNotifier.value-1
      :widget.quantityNotifier.value;
    });
  }

  // -----------------------------------------------
  // ------------- Build Method --------------------
  @override
  Widget build(BuildContext context) {
    int counter = widget.quantityNotifier.value;
    final size = MediaQuery.of(context).size;
    return 
    Container(
      //-------------- container settings ------------------
      height: size.height*.04,
      width: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: const Color.fromARGB(255, 255, 60, 0),
        border: BoxBorder.all(
          style: BorderStyle.solid ,
          color: Colors.black,
          width: 1),
      ),
      //--------------------------------------------------
      child:Row(
      children: [
        if (counter > 1)
  //------------------------------------------
  Expanded(
    child: InkWell(
      onTap: decreaseCounter,
      child: const SizedBox.expand(
        child: Center(
          child: Icon(
            Icons.remove,
            size: 20,
            color: Colors.black,
          ),
        ),
      ),
    ),
  )
else
  const Expanded(
    child: SizedBox.shrink(),
  ),

//-----------------------------------------
Container(width: 1.5, color: Colors.black),
Expanded(
  child: Center(
    child: Text(
      '$counter',
      style: const TextStyle(fontSize: 18, height: 1.0),
    ),
  ),
),
//--------------------------------------------
Container(width: 1.5, color: Colors.black),
Expanded(
  child: InkWell(
    onTap: increaseCounter,
    child: const SizedBox.expand(
      child: Center(
        child: Icon(
          Icons.add,
          size: 20,
          color: Colors.black,
        ),
      ),
    ),
  ),
),

      ],
    ) ,
    )
    ;
  }
}
