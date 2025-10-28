import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // const MyApp({super.key});
  String _message = "ini belum di klik";

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Pertemuan 5 User Interaction', selectionColor: Colors.redAccent,),
          actions: [
            // ==========================================
            // POP UP MENU BUTTON
            // ==========================================
            PopupMenuButton(
              itemBuilder: (context) => [
                PopupMenuItem(
                  child: Text("Profile"),
                  onTap: () {
                    setState(() {
                      _message = "Menu Profile Sudah di klik";
                    });
                  },
                ),
                PopupMenuItem(
                  child: Text("Settings"),
                  onTap: () {
                    setState(() {
                      _message = "Menu Settings Sudah di klik";
                    });
                  },
                ),
                PopupMenuItem(
                  child: Text("Log Out"),
                  onTap: () {
                    setState(() {
                      _message = "Menu Log out Sudah di klik";
                    });
                  },
                ),
              ],
            ),
          ],
        ),

        // ==========================================
        // DRAWER
        // ==========================================
        drawer: Drawer(
          child: ListView(
            children: [
              DrawerHeader(
                child: Icon(Icons.person, size: 100, color: Colors.pink),
                decoration: BoxDecoration(color: Colors.blue),
              ),
              ListTile(
                leading: Icon(Icons.menu),
                title: Text("Menu 1"),
                onTap: () {
                  setState(() {
                    _message = "Menu 1 Sudah di klik";
                  });
                },
              ),
              ListTile(
                leading: Icon(Icons.access_time),
                title: Text("Menu 2"),
                onTap: () {
                  setState(() {
                    _message = "Menu 2 Sudah di klik";
                  });
                },
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: Text("Menu 3"),
                onTap: () {
                  setState(() {
                    _message = "Menu 3 Sudah di klik";
                  });
                },
              ),
            ],
          ),
        ),

       body: Builder(
          builder: (context) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(_message),

                // Tombol pertama
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _message = "Tombol Sudah di klik";
                    });
                  },
                  child: Text("Click Me"),
                ),

                SizedBox(height: 20),

                // Tombol kedua (SnackBar)
                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Ini SnackBar"),
                        duration: Duration(seconds: 2),
                        action: SnackBarAction(
                          label: "OK",
                          onPressed: () {},
                        ),
                      ),
                    );
                  },
                  child: Text("Tampilkan SnackBar"),
                ),

                SizedBox(height: 20),

                // Tombol ketiga (Dialog)
                ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Text("Konfirmasi"),
                          content: Text("Apakah anda yakin ingin melanjutkan?"),
                          actions: [
                            TextButton(
                              onPressed: () {
                                setState(() {
                                  _message = "Dialog sudah di klik YA";
                                });
                                Navigator.of(context).pop();
                              },
                              child: Text("Ya"),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: Text("Tidak"),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: Text("Tampilkan Dialog"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}