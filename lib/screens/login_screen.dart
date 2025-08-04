import 'package:edureka_shopping/screens/signup_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import './homepage.dart';

class LoginScreen extends StatefulWidget {


 const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isVisible = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 100,right: 30,left: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const Text('Login',style: TextStyle(fontSize: 30,
                  fontWeight: FontWeight.w500,color:Color(0xff3AAA37)),),
              const SizedBox(height: 40,),
              Center(
                child: Column(

                  children: [
                    TextFormField(

                      decoration: const InputDecoration(
                        labelText: 'Email',
                        labelStyle: TextStyle(fontSize: 20)
                      ),
                      controller: emailController,
                    ),
                    const SizedBox(height: 20,),
                    TextFormField(

                      decoration:  InputDecoration(
                          labelText: 'Password',
                        suffixIcon: InkWell(
                            onTap: (){
                              setState(() {
                                isVisible = !isVisible;
                              });
                            },
                            child: Icon(isVisible?Icons.visibility:Icons.visibility_off_outlined)),
                        labelStyle: const TextStyle(fontSize: 20)
                      ),
                      controller: passwordController,
                      obscureText: isVisible,

                    ),
                  const  SizedBox(height: 30,),
                    InkWell(
                      onTap: (){
                        FocusScope.of(context).unfocus();

                        FirebaseAuth.instance.signInWithEmailAndPassword(email: emailController.text,
                            password: passwordController.text)
                            .then((value) =>  Navigator.pushReplacement(context,
                            MaterialPageRoute(builder: (builder)=>HomePage())))
                            .onError((error, stackTrace) {
                          SnackBar errorSnack = SnackBar(content: Text(error.toString()));
                          return ScaffoldMessenger.of(context).showSnackBar(errorSnack);
                        });
              // Navigator.pushReplacement(context, MaterialPageRoute(builder: (builder)=>HomePage()));
                      },
                      child: Container(
                        height: 50,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: const Color(0xff3AAA37),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child:const  Center(
                          child: Text('Login',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white,fontSize: 20),),),
                      ),
                    ),
                    SizedBox(height: 20.0,),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('dont have an account?',style: TextStyle(color: Colors.grey.shade700,fontSize: 18),),
                        SizedBox(width: 15,),

                        InkWell(
                            onTap: (){

                              Navigator.pushReplacement(context,MaterialPageRoute(builder: (builder)=>SignupScreen()));

                            },
                            child: const Text('Sign Up',style: TextStyle(fontSize: 22,fontWeight: FontWeight.w500,color: Color(0xff3AAA37)),))
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
