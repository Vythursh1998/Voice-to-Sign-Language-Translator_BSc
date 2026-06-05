// ignore_for_file: prefer_const_constructors, file_names, camel_case_types

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fyp_app/First%20Pages/SignIn.dart';
import 'package:fyp_app/Library.dart';
import 'package:fyp_app/Live_voiced.dart';
import 'package:fyp_app/aboutus.dart';
import 'package:fyp_app/recorded_voice.dart';
import 'package:get/get.dart';

class Home_Page extends StatefulWidget {
  const Home_Page({super.key});

  @override
  State<Home_Page> createState() => _Home_PageState();
}

class _Home_PageState extends State<Home_Page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      drawer: Drawer(
        child: ListView(
          // ignore: prefer_const_literals_to_create_immutables
          children: [
            // DrawerHeader(
            //   child: Column(
            //     crossAxisAlignment: CrossAxisAlignment.start,
            //     mainAxisAlignment: MainAxisAlignment.end,
            //     // ignore: prefer_const_literals_to_create_immutables
            //     children: [
            //       Row(
            //         // ignore: prefer_const_literals_to_create_immutables
            //         children: [
            //           Text(
            //             " Police",
            //             style: TextStyle(
            //                 fontSize: 30.0,
            //                 fontWeight: FontWeight.bold,
            //                 color: Color.fromARGB(255, 167, 209, 41)),
            //           ),
            //           Text(
            //             "Offence",
            //             style: TextStyle(
            //                 fontSize: 30.0,
            //                 fontWeight: FontWeight.bold,
            //                 color: Color.fromARGB(255, 97, 111, 57)),
            //           ),
            //         ],
            //       ),
            //       // Text(
            //       //   email.toString(),
            //       //   style: TextStyle(color: Color.fromARGB(255, 62, 67, 46)),
            //       // ),
            //     ],
            //   ),
            // ),
            SizedBox(
              height: 150.0,
            ),
            ListTile(
              leading: Icon(
                Icons.record_voice_over,
                color: Color.fromARGB(255, 167, 209, 41),
              ),
              title: const Text(
                'Live Voice',
                style: TextStyle(color: Color.fromARGB(255, 167, 209, 41)),
              ),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => Live_Voiced()));

                // //   Navigator.push(
                // //       context, MaterialPageRoute(builder: (context) => Maps()));
              },
            ),
            SizedBox(
              height: 20.0,
            ),
            ListTile(
              leading: Icon(
                Icons.record_voice_over,
                color: Color.fromARGB(255, 167, 209, 41),
              ),
              title: const Text(
                'Recorded voice',
                style: TextStyle(color: Color.fromARGB(255, 167, 209, 41)),
              ),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => Recorded_voice()));
              },
            ),
            // SizedBox(
            //   height: 20.0,
            // ),
            // ListTile(
            //   leading: Icon(
            //     Icons.my_library_books_rounded,
            //     color: Color.fromARGB(255, 167, 209, 41),
            //   ),
            //   title: const Text('Library',
            //       style: TextStyle(color: Color.fromARGB(255, 167, 209, 41))),
            //   onTap: () {
            //     Navigator.push(context,
            //         MaterialPageRoute(builder: (context) => Library()));
            //   },
            // ),
            SizedBox(
              height: 20.0,
            ),
            ListTile(
              leading: Icon(
                Icons.error,
                color: Color.fromARGB(255, 167, 209, 41),
              ),
              title: const Text('About Us',
                  style: TextStyle(color: Color.fromARGB(255, 167, 209, 41))),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => AboutUs()));
              },
            ),
            SizedBox(
              height: 20.0,
            ),
            ListTile(
              leading: Icon(
                Icons.logout_outlined,
                color: Color.fromARGB(255, 167, 209, 41),
              ),
              title: const Text('signout',
                  style: TextStyle(color: Color.fromARGB(255, 167, 209, 41))),
              onTap: () async {
                final FirebaseAuth auth = FirebaseAuth.instance;
                await auth.signOut();
                Get.to(() => SignIn(),
                    transition: Transition.fade,
                    duration: Duration(seconds: 5));
              },
            ),
          ],
        ),
      ),
    );
  }
}
