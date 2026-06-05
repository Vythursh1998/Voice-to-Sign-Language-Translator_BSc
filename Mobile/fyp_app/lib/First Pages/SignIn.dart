// ignore_for_file: prefer_const_constructors, file_names,

import 'package:fluttertoast/fluttertoast.dart';
import 'package:fyp_app/homePage.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fyp_app/First%20Pages/SignUp.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  final GlobalKey<FormState> _userLoginFormKey = GlobalKey();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text("Welcome Back"),
      // ),
      body: SingleChildScrollView(
        child: Stack(children: [
          Container(
            height: MediaQuery.of(context).size.height,
            decoration: BoxDecoration(
              color: const Color(0xff7c94b6),
              image: const DecorationImage(
                  image: AssetImage(
                    "assets/welcome.gif",
                  ),
                  fit: BoxFit.cover,
                  opacity: 0.75),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 370.0, left: 10.0, right: 10.0),
            child: Form(
              key: _userLoginFormKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextFormField(
                    style: TextStyle(color: Colors.white),
                    keyboardType: TextInputType.emailAddress,
                    cursorColor: Colors.white,
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.all(0.0),
                      labelText: 'Email',
                      hintText: 'Email',
                      labelStyle: TextStyle(
                        color: Colors.white,
                        fontSize: 14.0,
                        fontWeight: FontWeight.w100,
                      ),
                      hintStyle: TextStyle(
                        color: Colors.white,
                        fontSize: 14.0,
                      ),
                      prefixIcon: Icon(
                        Icons.email,
                        color: Colors.white,
                        size: 18,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide:
                            BorderSide(color: Colors.grey.shade200, width: 2),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      floatingLabelStyle: TextStyle(
                        color: Colors.white,
                        fontSize: 18.0,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white, width: 1.5),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    controller: email,
                    validator: (value) =>
                        value!.isEmpty ? 'Email cannot be blank' : null,
                  ),
                  SizedBox(
                    height: 20.0,
                  ),
                  TextFormField(
                    style: TextStyle(color: Colors.white),
                    keyboardType: TextInputType.visiblePassword,
                    cursorColor: Colors.white,
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.all(0.0),
                      labelText: 'Password',
                      hintText: 'Password',
                      labelStyle: TextStyle(
                        color: Colors.white,
                        fontSize: 14.0,
                        fontWeight: FontWeight.w400,
                      ),
                      hintStyle: TextStyle(
                        color: Colors.white,
                        fontSize: 14.0,
                      ),
                      prefixIcon: Icon(
                        Icons.password,
                        color: Color.fromARGB(255, 253, 239, 249),
                        size: 18,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide:
                            BorderSide(color: Colors.grey.shade200, width: 2),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      floatingLabelStyle: TextStyle(
                        color: Colors.white,
                        fontSize: 18.0,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white, width: 1.5),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    controller: password,
                    validator: (value) =>
                        value!.isEmpty ? 'Password cannot be blank' : null,
                  ),
                  SizedBox(
                    height: 20.0,
                  ),
                  MaterialButton(
                      onPressed: () {
                        if (_userLoginFormKey.currentState!.validate()) {
                          FirebaseAuth auth = FirebaseAuth.instance;
                          auth.signInWithEmailAndPassword(
                              email: email.text.trim(),
                              password: password.text.trim());
                          final User? user = auth.currentUser;
                          if (user != null) {
                            Fluttertoast.showToast(
                                msg: "Welcome Back to Friendly-Talk",
                                toastLength: Toast.LENGTH_SHORT,
                                gravity: ToastGravity.BOTTOM,
                                timeInSecForIosWeb: 1,
                                backgroundColor: Color.fromRGBO(115, 3, 192, 1),
                                textColor: Colors.white,
                                fontSize: 16.0);
                            Get.to(() => Home_Page(),
                                transition: Transition.fadeIn,
                                duration: Duration(seconds: 3));
                          } else {
                            Fluttertoast.showToast(
                                msg: "INVALID CREDENTIALS!",
                                toastLength: Toast.LENGTH_SHORT,
                                gravity: ToastGravity.BOTTOM,
                                timeInSecForIosWeb: 1,
                                backgroundColor:
                                    Color.fromARGB(255, 115, 3, 192),
                                textColor: Colors.red,
                                fontSize: 16.0);
                          }
                        }
                      },
                      child: Text(
                        "SignIn",
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                      )),
                  SizedBox(
                    height: 20.0,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Don\'t have an account?',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 14.0,
                            fontWeight: FontWeight.bold),
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.to(() => SignUp(),
                              transition: Transition.circularReveal,
                              duration: Duration(seconds: 5));
                        },
                        child: Text(
                          ' SignUp',
                          style: TextStyle(
                              color: Color.fromARGB(255, 236, 56, 188),
                              fontSize: 14.0,
                              fontWeight: FontWeight.bold),
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
