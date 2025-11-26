import 'package:flutter/material.dart';
import 'package:layoutdasar/column.dart';
import 'package:layoutdasar/grid_view.dart';
import 'package:layoutdasar/list_view.dart';
import 'package:layoutdasar/nested.dart';
import 'package:layoutdasar/pageView.dart';
import 'package:layoutdasar/row.dart';
import 'package:layoutdasar/tabView.dart';
import 'container.dart';

void main() {
  // runApp(const ContainerExample());
  // runApp(const RowExample());
  // runApp(const ColumnExample());
  // runApp(const GridViewExample());
  // runApp(ListViewExample());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


// @override
// Widget build(BuildContext context) {
//   return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Nested(),
//     );
//   }

// @override
// Widget build(BuildContext context) {
//   return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: TabView(),
//     );
//   }

@override
Widget build(BuildContext context) {
  return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PageViewExample(),
    );
  }
}

