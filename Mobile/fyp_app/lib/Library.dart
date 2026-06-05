// // ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, file_names

// import 'package:flutter/material.dart';
// import 'package:fyp_app/sub_Files/Letters.dart';
// import 'package:fyp_app/sub_Files/Words.dart';

// class Library extends StatefulWidget {
//   const Library({super.key});

//   @override
//   State<Library> createState() => _LibraryState();
// }

// class _LibraryState extends State<Library> {
//   int _selectedIndex = 0;
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }

//   static const List<Widget> _pages = <Widget>[Letters(), Words()];
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Library")),
//       body: _pages.elementAt(_selectedIndex),
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _selectedIndex, //New
//         onTap: _onItemTapped,
//         items: [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.text_fields),
//             label: 'Letters',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.wordpress),
//             label: 'Words',
//           ),
//         ],
//       ),
//     );
//   }
// }
