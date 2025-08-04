import 'package:flutter/material.dart';

class ToogleSizedButtons extends StatefulWidget {
  const ToogleSizedButtons({Key? key}) : super(key: key);

  @override
  State<ToogleSizedButtons> createState() => _ToogleSizedButtonsState();
}

class _ToogleSizedButtonsState extends State<ToogleSizedButtons> {


  List<bool> isSelected = [false,true,false,false];
  @override
  Widget build(BuildContext context) {
    return Column(

      children: [
      Divider(color: Colors.blue,height: 15,),
      Container(
        color: Colors.grey.shade300,
        child: ToggleButtons(
          splashColor: Color(0xff3AAA37),
          isSelected: isSelected,
        selectedColor: Colors.white,
        fillColor: Color(0xff3AAA37),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text('S',style: TextStyle(fontSize: 18),),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text('M',style: TextStyle(fontSize: 18),),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text('L',style: TextStyle(fontSize: 18),),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text('XL',style: TextStyle(fontSize: 18),),
          ),

        ],
        onPressed: (int newIndex){
          setState(() {
            for(int index = 0;index<isSelected.length;index++){
              if(index==newIndex){
                isSelected[index] = true;
              }
              else{
                isSelected[index]=false;
              }

            }

          });
        },
        ),
      )

      ],
    );
  }
}
