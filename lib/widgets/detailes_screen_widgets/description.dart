import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:expandable_text/expandable_text.dart';

class Description extends StatelessWidget {
  final DocumentSnapshot documentSnapshot;

  const Description({super.key,required this.documentSnapshot});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Description',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w500),
        ),
        SizedBox(
          height: 10,
        ),
        ExpandableText(this.documentSnapshot['description'],
            expandText: 'more',
          collapseText: 'less',
          linkColor: Colors.blue,
          maxLines: 3,
        )
      ],
    );
  }
}