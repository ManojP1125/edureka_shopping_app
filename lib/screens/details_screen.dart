import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edureka_shopping/widgets/detailes_screen_widgets/toogle_buttons.dart';
import 'package:flutter/material.dart';

import '../widgets/detailes_screen_widgets/description.dart';
import '../widgets/detailes_screen_widgets/details_title.dart';
import '../widgets/detailes_screen_widgets/rating_reviews.dart';


class DetailsScreen extends StatefulWidget {
  final DocumentSnapshot documentSnapshot;

  const DetailsScreen({super.key,required this.documentSnapshot});



  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff3AAA37),
        foregroundColor: Colors.white,
        actions: [
          Icon(Icons.search),
          SizedBox(width: 10,),
          Icon(Icons.notifications_outlined),
          SizedBox(width: 10,)
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top: 5, right: 20, left: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: MediaQuery.of(context).size.height / 4,
                width: MediaQuery.of(context).size.width,
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10)),
                  color: Colors.blue,
                ),
                child: Image.network(widget.documentSnapshot['image'],fit: BoxFit.fill,),
              ),
              SizedBox(
                height: 15,
              ),
              ItemTitle(documentSnapshot: widget.documentSnapshot,),
              Divider(
                height: 15,
                color: Colors.blueAccent,
              ),
              RatingReviews(documentSnapshot: widget.documentSnapshot,),
              Divider(
                height: 15,
                color: Colors.blueAccent,
              ),
             Description(documentSnapshot: widget.documentSnapshot,),


              ToogleSizedButtons(),

            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(8.0),
        child:Container(
          height: 60,
          decoration: BoxDecoration(
            color: Color(0xff3AAA37),
            borderRadius: BorderRadius.circular(10),

          ),
          child: Center(
            child: Text('Buy Now',style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.w700),),
          ),

        )
      ),
    );
  }
}
