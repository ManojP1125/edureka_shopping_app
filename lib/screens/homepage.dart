import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edureka_shopping/widgets/homepage_widgets/top_new_card.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../widgets/homepage_widgets/categories_card.dart';
import '../widgets/homepage_widgets/categories_heading.dart';
import '../widgets/homepage_widgets/products_card.dart';
import '../widgets/homepage_widgets/searchbar.dart';
import 'login_screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final CollectionReference _products =
  FirebaseFirestore.instance.collection('products');
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      drawer: Drawer(
        // Add a ListView to the drawer. This ensures the user can scroll
        // through the options in the drawer if there isn't enough vertical
        // space to fit everything.
        child: ListView(
          // Important: Remove any padding from the ListView.
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Color(0xff3AAA37),
              ),
              child: Text('User Name',style: TextStyle(fontSize: 25),),
            ),
            ListTile(
              leading: Icon(Icons.logout_sharp,size: 35,),
              title: const Text('Logout',style: TextStyle(fontSize: 20),),
              onTap: () {
                FirebaseAuth.instance.signOut().then((value) => Navigator.push(
                    context,
                    MaterialPageRoute(builder: ((context) => LoginScreen()))));
              },
            ),
          ],
        ),
      ),

      appBar: AppBar(

        leading: Builder(
          builder: (BuildContext context) {
            return IconButton(
              icon: const Icon(
                Icons.menu,
                color: Colors.black,
                size: 28, // Changing Drawer Icon Size
              ),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
              tooltip: MaterialLocalizations.of(context).openAppDrawerTooltip,
            );
          },
        ),
        elevation: 8,
        backgroundColor: Color(0xff3AAA37),
        actions: [
          IconButton(
            color: Colors.black,
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // handle the press
            },
          ),
          IconButton(
            color: Colors.black,
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              // handle the press
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: StreamBuilder(
            stream: _products.snapshots(),
            builder: (context, snapshot) {
    if (snapshot.hasError) {
    return Center(child: Text(snapshot.error.toString()));
    }
    if (snapshot.hasData) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SearchBar(),
          SizedBox(height: 20,),
          Categories(headingText: 'Categories', snapshot: snapshot.data!,),
          SizedBox(height: 10,),
          CategoriesCard(snapshot: snapshot.data!,),
          SizedBox(height: 10,),
          Categories(headingText: 'Discounted',snapshot: snapshot.data!,),
          SizedBox(height: 10,),
          ProductsCard(snapshot: snapshot.data!,),
          SizedBox(height: 10,),
          Categories(headingText: 'Top new',snapshot: snapshot.data!,),
          SizedBox(height: 10,),
          TopNewCard(snapshot: snapshot.data!,)


        ],
      );
    }
    else{
      return const Center(child: CircularProgressIndicator());
    }
            }
          ),
        ),
      ),
    );
  }
}
