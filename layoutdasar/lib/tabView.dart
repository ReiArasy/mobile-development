import 'package:flutter/material.dart';


class TabView extends StatelessWidget {
  const TabView({super.key});

  @override
  Widget build(BuildContext context){
    return DefaultTabController(
      length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: const Text("nested row and column"),
            bottom: const TabBar(
              tabs: [
                Tab(icon: Icon (Icons.home)),
                Tab (icon: Icon (Icons.star)),
                Tab (icon: Icon (Icons.person)),
              ],
            ),
          ),
          body: const TabBarView(children:  [
            Center (child: Text ("Home Page")),
            Center (child: Text ("Star Page")),
            Center (child: Text ("Profile Page")),
          ]),
        ),          
    );
  }
}