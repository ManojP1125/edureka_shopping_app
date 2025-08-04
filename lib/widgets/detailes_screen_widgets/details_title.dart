import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';


class ItemTitle extends StatelessWidget {
  final DocumentSnapshot documentSnapshot;

  const ItemTitle({super.key,required this.documentSnapshot});


  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          this.documentSnapshot['name'],
          style: TextStyle(fontWeight: FontWeight.w500, fontSize: 25),
        ),
        SizedBox(
          height: 5,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
             this.documentSnapshot['discountPrice'].toString(),
              style: TextStyle(
                  color:Color(0xff3AAA37),
                  fontSize: 24,
                  fontWeight: FontWeight.w700),
            ),
            SizedBox(
              width: 15,
            ),
            Text(
              this.documentSnapshot['originalPrice'].toString(),
              style: TextStyle(
                fontSize: 16,
                color: Colors.red,
                decoration: TextDecoration.lineThrough,
                decorationThickness: 1,
                fontWeight: FontWeight.w400
              ),
            )
          ],
        )
      ],
    );
  }
}
