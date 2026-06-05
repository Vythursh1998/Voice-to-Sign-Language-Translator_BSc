// ignore_for_file: prefer_const_constructors, unrelated_type_equality_checks, avoid_print, file_names
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:fyp_app/First%20Pages/SignIn.dart';
import 'package:fyp_app/homePage.dart';
import 'package:get/get.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController name = TextEditingController();
  TextEditingController uname = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(children: [
          Container(
            height: MediaQuery.of(context).size.height,
            decoration: BoxDecoration(
              color: const Color(0xff7c94b6),
              image: const DecorationImage(
                  image: AssetImage(
                    "assets/hi.gif",
                  ),
                  fit: BoxFit.cover,
                  opacity: 0.75),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 330.0, left: 10.0, right: 10.0),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  TextFormField(
                    style: TextStyle(color: Color.fromARGB(255, 253, 239, 249)),
                    keyboardType: TextInputType.emailAddress,
                    cursorColor: Color.fromARGB(255, 253, 239, 249),
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.all(0.0),
                      labelText: 'User Name',
                      hintText: 'User Name',
                      labelStyle: TextStyle(
                        color: Color.fromARGB(255, 253, 239, 249),
                        fontSize: 14.0,
                        fontWeight: FontWeight.w400,
                      ),
                      hintStyle: TextStyle(
                        color: Color.fromARGB(255, 253, 239, 249),
                        fontSize: 14.0,
                      ),
                      prefixIcon: Icon(
                        Icons.person,
                        color: Color.fromARGB(255, 253, 239, 249),
                        size: 18,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide:
                            BorderSide(color: Colors.grey.shade200, width: 2),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      floatingLabelStyle: TextStyle(
                        color: Color.fromARGB(255, 253, 239, 249),
                        fontSize: 18.0,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: Color.fromARGB(255, 253, 239, 249),
                            width: 1.5),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    controller: uname,
                    validator: (value) =>
                        value!.isEmpty ? 'User Name cannot be blank' : null,
                  ),
                  SizedBox(
                    height: 20.0,
                  ),
                  TextFormField(
                    style: TextStyle(color: Color.fromARGB(255, 253, 239, 249)),
                    keyboardType: TextInputType.emailAddress,
                    cursorColor: Color.fromARGB(255, 253, 239, 249),
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.all(0.0),
                      labelText: 'Email',
                      hintText: 'Email',
                      labelStyle: TextStyle(
                        color: Color.fromARGB(255, 253, 239, 249),
                        fontSize: 14.0,
                        fontWeight: FontWeight.w400,
                      ),
                      hintStyle: TextStyle(
                        color: Color.fromARGB(255, 253, 239, 249),
                        fontSize: 14.0,
                      ),
                      prefixIcon: Icon(
                        Icons.email,
                        color: Color.fromARGB(255, 253, 239, 249),
                        size: 18,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide:
                            BorderSide(color: Colors.grey.shade200, width: 2),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      floatingLabelStyle: TextStyle(
                        color: Color.fromARGB(255, 253, 239, 249),
                        fontSize: 18.0,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: Color.fromARGB(255, 253, 239, 249),
                            width: 1.5),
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
                    style: TextStyle(color: Color.fromARGB(255, 253, 239, 249)),
                    keyboardType: TextInputType.emailAddress,
                    cursorColor: Color.fromARGB(255, 253, 239, 249),
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.all(0.0),
                      labelText: 'Password',
                      hintText: 'Password',
                      labelStyle: TextStyle(
                        color: Color.fromARGB(255, 253, 239, 249),
                        fontSize: 14.0,
                        fontWeight: FontWeight.w400,
                      ),
                      hintStyle: TextStyle(
                        color: Color.fromARGB(255, 253, 239, 249),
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
                        color: Color.fromARGB(255, 253, 239, 249),
                        fontSize: 18.0,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: Color.fromARGB(255, 253, 239, 249),
                            width: 1.5),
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
                      onPressed: () async {
                        try {
                          if (formKey.currentState!.validate()) {
                            final credential = await FirebaseAuth.instance
                                .createUserWithEmailAndPassword(
                              email: email.text.trim(),
                              password: password.text.trim(),
                            );
                            if (credential != Null) {
                              final FirebaseAuth auth = FirebaseAuth.instance;
                              final User? user = auth.currentUser;
                              final uid = user!.uid;
                              FirebaseFirestore.instance
                                  .collection("Data")
                                  .doc(uid)
                                  .set({
                                'username': uname.text.trim(),
                                'email': email.text.trim(),
                                'password': password.text.trim(),
                                'uid': uid,
                              });

                              Fluttertoast.showToast(
                                  msg: "Welcome to Friendly-Talk",
                                  toastLength: Toast.LENGTH_SHORT,
                                  gravity: ToastGravity.BOTTOM,
                                  timeInSecForIosWeb: 1,
                                  backgroundColor: Colors.blue,
                                  textColor: Colors.white,
                                  fontSize: 16.0);
                              Get.to(() => Home_Page(),
                                  transition: Transition.fadeIn,
                                  duration: Duration(seconds: 5));
                            } else {
                              Fluttertoast.showToast(
                                  msg: "Something went wrong!",
                                  toastLength: Toast.LENGTH_SHORT,
                                  gravity: ToastGravity.BOTTOM,
                                  timeInSecForIosWeb: 1,
                                  backgroundColor: Colors.red,
                                  textColor: Colors.white,
                                  fontSize: 16.0);
                            }
                          }
                        } catch (e) {
                          print(e.toString());
                        }
                      },
                      child: Text(
                        "SignUp",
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
                        'Already have an account?',
                        style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 14.0,
                            fontWeight: FontWeight.w400),
                      ),
                      GestureDetector(
                        onTap: () async {
                          Get.to(() => SignIn(),
                              transition: Transition.size,
                              duration: Duration(seconds: 5));
                        },
                        child: Text(
                          ' SignIn',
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
