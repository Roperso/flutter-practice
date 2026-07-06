import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: OutlinedButtonPage(),
    );
  }
}

class OutlinedButtonPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Latihan OutlinedButton"),
      ),
      body: Center(
        child: OutlinedButton.icon(
          icon: Icon(Icons.cancel),
          label: Text("BATAL"),
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: Colors.blueGrey,
            minimumSize: Size(180, 60),
            elevation: 15,
            shadowColor: Colors.deepOrange,
            side: BorderSide(
              color: Colors.deepOrange,
              width: 2,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          onPressed: () {
            print("Aksi dibatalkan");
          },
        ),
      ),
    );
  }
}