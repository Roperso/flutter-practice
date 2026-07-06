import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ElevatedButtonPage(),
    );
  }
}

class ElevatedButtonPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Latihan ElevatedButton"),
      ),
      body: Center(
        child: ElevatedButton.icon(
          icon: Icon(Icons.download),
          label: Text("DOWNLOAD"),
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: Colors.purple,
            minimumSize: Size(200, 60),
            elevation: 20,
            shadowColor: Colors.teal,
            side: BorderSide(
              color: Colors.black,
              width: 2,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
          ),
          onPressed: () {
            print("Download berhasil");
          },
        ),
      ),
    );
  }
}