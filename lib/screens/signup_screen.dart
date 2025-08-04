import 'package:edureka_shopping/screens/homepage.dart';
import 'package:edureka_shopping/screens/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
   const SignupScreen({Key? key}) : super(key: key);

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
   TextEditingController emailController = TextEditingController();
   TextEditingController passwordController = TextEditingController();
   TextEditingController nameController = TextEditingController();
   bool isVisible =true;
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
              const Text('SignUp',style: TextStyle(fontSize: 30,
                  fontWeight: FontWeight.w500,color: Color(0xff3AAA37)),),
              const SizedBox(height: 40,),
              Center(
                child: Column(

                  children: [
                    TextFormField(

                      decoration: const InputDecoration(
                          labelText: 'Name',
                          labelStyle: TextStyle(fontSize: 20)
                      ),
                      controller: nameController,
                    ),
                    const SizedBox(height: 20,),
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
                          FirebaseAuth.instance.createUserWithEmailAndPassword(email: emailController.text,
                              password:passwordController.text).then((value){
                                return Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>const HomePage()));
                          } ).onError((error, stackTrace) {
                          SnackBar errorSnack;
                          errorSnack = SnackBar(content: Text(error.toString()));
                          return ScaffoldMessenger.of(context).showSnackBar(errorSnack);

                          },
                          );

                      },
                      child: Container(
                        height: 50,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Color(0xff3AAA37),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child:const  Center(
                          child: Text('Sign Up',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white,fontSize: 20),),),
                      ),
                    ),
                    SizedBox(height: 20.0,),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Already have an account?',style: TextStyle(color: Colors.grey.shade700,fontSize: 18),),
                        SizedBox(width: 15,),

                        InkWell(
                            onTap: (){

                                Navigator.push(context, MaterialPageRoute(builder: (builder)=>LoginScreen()));
                            },
                            child: const Text('Sign In',style: TextStyle(fontSize: 22,fontWeight: FontWeight.w500,color: Color(0xff3AAA37)),))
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
