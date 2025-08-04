import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../../screens/details_screen.dart';

class ProductsCard extends StatefulWidget {
  const ProductsCard({super.key,required this.snapshot});
  final QuerySnapshot snapshot;

  @override
  State<ProductsCard> createState() => _ProductsCardState();
}

class _ProductsCardState extends State<ProductsCard> {

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      child: ListView.separated(
        itemBuilder: (context,index){

          final DocumentSnapshot documentSnapshot =
          widget.snapshot.docs[index];

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 180,
                height: 250,
                child: Card(

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      InkWell(
                        child: Container(
                          height: 150,
                          width: 180,
                          decoration: BoxDecoration(
                            color: Colors.pinkAccent,
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          child: Image.network(documentSnapshot['image'],fit: BoxFit.fill,),
                        ),
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (builder)=>DetailsScreen(documentSnapshot:documentSnapshot)));
                        },
                      ),
                      Text('Rs. ${documentSnapshot['discountPrice'].toString()}',style: TextStyle(color: Color(0xff3AAA37),fontSize: 18),),
                      Text(documentSnapshot['name'],style: TextStyle(fontSize: 16),)

                    ],
                  ),

                ),
              ),
              SizedBox(
                 width: 150,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Text(documentSnapshot['discountPrice'].toString()),
                    // Text(documentSnapshot['name'],)
                  ],
                ),
              )
              // Text(documentSnapshot['discountPrice'].toString()),
              // Text(documentSnapshot['name'],)

            ],
          );

        },
        separatorBuilder: (context,index)=>const SizedBox(width: 10,),
        itemCount: widget.snapshot.docs.length-5,
        scrollDirection: Axis.horizontal,),
    );
  }
}

