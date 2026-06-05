// ignore_for_file: prefer_const_constructors, camel_case_types, sort_child_properties_last

import 'package:flutter/material.dart';
import 'package:fyp_app/First%20Pages/SignIn.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fyp_app/homePage.dart';
import 'package:shimmer/shimmer.dart';

class First_Page extends StatefulWidget {
  const First_Page({super.key});

  @override
  State<First_Page> createState() => _First_PageState();
}

class _First_PageState extends State<First_Page> {
  @override
  void initState() {
    // ignore: todo
    // TODO: implement initState
    super.initState();
    Future.delayed(const Duration(seconds: 8), () {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => const MainPage()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Shimmer.fromColors(
            child: Text(
              'Friendly-Talk',
              style: const TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
            ),
            baseColor: Color.fromARGB(255, 115, 3, 192),
            highlightColor: Color.fromARGB(255, 253, 239, 249)),
      ),
    );
  }
}

class MainPage extends StatelessWidget {
  const MainPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return Home_Page();
          } else {
            return SignIn();
          }
        },
      ),
    );
  }
}
