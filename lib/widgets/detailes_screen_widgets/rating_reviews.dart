import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';


class RatingReviews extends StatelessWidget {
  final DocumentSnapshot documentSnapshot;

  const RatingReviews({super.key,required this.documentSnapshot});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              height: 40,
              width: 55,
              decoration: BoxDecoration(
                color: Color(0xff3AAA37),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                  child: Text(
                    this.documentSnapshot['rating'].toString(),
                    style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.bold),
                  )),
            ),
            SizedBox(
              width: 20,
            ),
            Text(
              this.documentSnapshot['comment'],
              style: TextStyle(
                  fontWeight: FontWeight.w500, fontSize: 21),
            ),
          ],
        ),
        Row(
          children: [
            Text(
              this.documentSnapshot['review'].toString(),
              style: TextStyle(fontSize: 21,fontWeight: FontWeight.w700,color: Colors.grey),
            ),
            Text(
              ' Reviews',
              style: TextStyle(fontSize: 17,fontWeight: FontWeight.w500,color: Colors.grey),
            ),
          ],
        )
      ],
    );
  }
}
