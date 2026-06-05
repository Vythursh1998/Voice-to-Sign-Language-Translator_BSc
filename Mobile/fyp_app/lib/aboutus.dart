// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';

class AboutUs extends StatefulWidget {
  const AboutUs({super.key});

  @override
  State<AboutUs> createState() => _AboutUsState();
}

class _AboutUsState extends State<AboutUs> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("About Us")),
      body: Container(
        color: Color.fromARGB(255, 201, 208, 214),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          // ignore: prefer_const_literals_to_create_immutables
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "This is the voice to sign language real-time translator.\nWhich is done for the final year project purposes. \nFor the more details please don’t be hesitate to contact us.",
                    style:
                        TextStyle(fontWeight: FontWeight.w500, fontSize: 15.0),
                  ),
                ),
              ),
            ),
            Text(
              "Contact details,",
              style: TextStyle(
                fontWeight: FontWeight.w200,
                fontSize: 15.0,
              ),
            ),
            Text(
              "M.Vythursh",
              style: TextStyle(fontWeight: FontWeight.w200, fontSize: 15.0),
            ),
            Text(
              "vythurshm@sltc.ac.lk",
              style: TextStyle(fontWeight: FontWeight.w200, fontSize: 15.0),
            ),
            Text(
              "+94772288248",
              style: TextStyle(fontWeight: FontWeight.w200, fontSize: 15.0),
            ),
          ],
        ),
      ),
    );
  }
}
