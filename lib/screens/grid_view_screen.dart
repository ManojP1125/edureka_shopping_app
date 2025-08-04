import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edureka_shopping/screens/details_screen.dart';
import 'package:flutter/material.dart';

class GridViewScreen extends StatelessWidget {
  final QuerySnapshot snapshot;
  const GridViewScreen({super.key, required this.snapshot});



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
        physics: BouncingScrollPhysics(),
        child: Padding(
          padding:const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Featured',style: TextStyle(fontSize: 25,fontWeight: FontWeight.w500),),
              SizedBox(height: 20,),

              GridView.builder(gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,mainAxisSpacing: 20,crossAxisSpacing:20,),
                  itemBuilder: (context,index){
                DocumentSnapshot documentSnapshot = this.snapshot.docs[index];
                return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  elevation: 8,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: InkWell(
                              child: Container(

                                decoration: BoxDecoration(
                                  color: Colors.pinkAccent,
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                width: double.infinity,
                                height: double.infinity,
                                child: Image.network(documentSnapshot['image'],fit: BoxFit.fill,),
                              ),
                              onTap: (){
                                Navigator.push(context, MaterialPageRoute(builder: (builder)=>DetailsScreen(documentSnapshot: documentSnapshot,)));
                              },
                            ),
                      ),
                      Text(documentSnapshot['discountPrice'].toString(),
                        style: TextStyle(fontSize: 20,
                        color: Color(0xff3AAA37)),),
                      Text(documentSnapshot['name'],style: TextStyle(fontSize: 18),)
                    ],
                  ),
                );
                  },
                itemCount: this.snapshot.docs.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                  )
            ],
          ),
        ),
      ),
    );
  }
}
