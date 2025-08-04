import 'package:edureka_shopping/screens/login_screen.dart';
import 'package:edureka_shopping/screens/signup_screen.dart';
import 'package:edureka_shopping/screens/splash_screen.dart';
import 'package:edureka_shopping/widgets/homepage_widgets/products_card.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
void main() async{
WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}

