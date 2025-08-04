import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edureka_shopping/screens/grid_view_screen.dart';
import 'package:flutter/material.dart';
class CategoriesCard extends StatelessWidget {
  final QuerySnapshot snapshot;
  const CategoriesCard({super.key,required  this.snapshot});




  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 60,
        width: double.infinity,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              FeaturesCard(color: Colors.blue, title: 'Women', snapshot: snapshot,),
              SizedBox(width: 10,),
              FeaturesCard(color: Colors.orangeAccent, title: 'Men', snapshot: snapshot,),
              SizedBox(width: 10,),
              FeaturesCard(color: Colors.yellowAccent, title: 'Kids', snapshot: snapshot,),
              SizedBox(width: 10,),
              FeaturesCard(color: Colors.purpleAccent.shade100, title: 'Wearables', snapshot: snapshot,)
            ],
          ),
        ));
  }
}

class FeaturesCard extends StatelessWidget {
  final Color color;
  final String title;
  final QuerySnapshot snapshot;

  const FeaturesCard({super.key,required this.color,required this.title, required this.snapshot,});


  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:() {
        Navigator.push(context, MaterialPageRoute(builder:(builder)=>GridViewScreen(snapshot:snapshot)));
      },
      child: Card(
        elevation: 10,
        child: Container(
          color: color,
          height: 150,
          width: 100,
          child: Center(child: Text(title)),
        ),

      ),
    );
  }
}