import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edureka_shopping/screens/grid_view_screen.dart';
import 'package:flutter/material.dart';

class Categories extends StatelessWidget {
  final String headingText;
  final QuerySnapshot snapshot;
  const Categories({super.key, required this.headingText, required this.snapshot});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(headingText,style: const TextStyle(fontSize: 20,color: Colors.black54),),
         InkWell(
             onTap: (){

               Navigator.push(context, MaterialPageRoute(builder:(builder)=>GridViewScreen(snapshot: snapshot,)));
             },
             child: Text('see all',textAlign:TextAlign.center,style: TextStyle(color: Colors.black54),)),
      ],
    );
  }
}