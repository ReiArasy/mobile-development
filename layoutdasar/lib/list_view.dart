import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class ListViewExample extends StatelessWidget{
  const ListViewExample ({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('ListView Example'),
        ),

    body: ListView(
    children: <Widget>[
    Container(
      height: 100,
      decoration: BoxDecoration(
        color: Colors.red,
        border: Border.all (color: Colors.purple, width: 4)),                
        ),

     Container(
      height: 100,
      decoration: BoxDecoration(
        color: Colors.red,
        border: Border.all (color: Colors.purple, width: 4)),                
        ),

     Container(
      height: 100,
      decoration: BoxDecoration(
        color: Colors.red,
        border: Border.all (color: Colors.purple, width: 4)),                
        ),

       Container(
      height: 100,
      decoration: BoxDecoration(
        color: Colors.red,
        border: Border.all (color: Colors.purple, width: 4)),                
        ),

       Container(
      height: 100,
      decoration: BoxDecoration(
        color: Colors.red,
        border: Border.all (color: Colors.purple, width: 4)),                
        ),

       Container(
      height: 100,
      decoration: BoxDecoration(
        color: Colors.red,
        border: Border.all (color: Colors.purple, width: 4)),                
        ),

       Container(
      height: 100,
      decoration: BoxDecoration(
        color: Colors.red,
        border: Border.all (color: Colors.purple, width: 4)),                
        ),

       Container(
      height: 100,
      decoration: BoxDecoration(
        color: Colors.red,
        border: Border.all (color: Colors.purple, width: 4)),                
        ),

       Container(
      height: 100,
      decoration: BoxDecoration(
        color: Colors.red,
        border: Border.all (color: Colors.purple, width: 4)),                
        ),
  ],
    ),
      )
    );
  }
}
  
  // @override
  // Widget build(BuildContext context) {
  //   return MaterialApp(
  //     home: Scaffold(
  //       appBar: AppBar(
  //         title: const Text('ListView Example'),
  //       ),
  //       body: ListView.builder(
  //           itemCount: mywidget.length,
  //           scrollDirection: Axis.horizontal,
  //           itemBuilder: (context, index) {
  //             return mywidget[index];
  //           },
  //       ),
  //     ),
  //   );
  // }
