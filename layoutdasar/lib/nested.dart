import 'package:flutter/material.dart';

class Nested extends StatelessWidget {
  const Nested({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nested Row and Column")),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.red,
                border: Border.all(color: Colors.purple, width: 4),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: const [
                  Icon(Icons.favorite, color: Colors.white),
                  SizedBox(height: 5),
                  Text("data"),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.red,
                border: Border.all(color: Colors.purple, width: 4),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: const [
                  Icon(Icons.favorite, color: Colors.white),
                  SizedBox(height: 5),
                  Text("data"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
