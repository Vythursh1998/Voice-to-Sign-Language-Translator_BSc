// ignore_for_file: camel_case_types, prefer_const_constructors

import 'package:flutter/material.dart';

class Recorded_voice extends StatefulWidget {
  const Recorded_voice({super.key});

  @override
  State<Recorded_voice> createState() => _Recorded_voiceState();
}

class _Recorded_voiceState extends State<Recorded_voice> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Recorded Voice"),
      ),
      body: SingleChildScrollView(
          child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            color: Colors.grey,
          ),
          Container(
            width: 50,
            height: 50,
            color: Colors.grey,
          ),
        ],
      )),
    );
  }
}
