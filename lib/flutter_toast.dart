import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ToastPage(),
    );
  }
}

class ToastPage extends StatelessWidget {

  void showToast(String pesan) {
    Fluttertoast.showToast(
      msg: pesan,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.blue,
      textColor: Colors.white,
      fontSize: 16,
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Flutter Toast"),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            ElevatedButton(
              onPressed: () {
                showToast("Login Berhasil");
              },
              child: Text("Show Success Toast"),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Fluttertoast.showToast(
                  msg: "Data berhasil disimpan",
                  gravity: ToastGravity.CENTER,
                  backgroundColor: Colors.green,
                  textColor: Colors.white,
                );
              },

              child: Text("Show Center Toast"),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Fluttertoast.showToast(
                  msg: "Terjadi Kesalahan!",
                  gravity: ToastGravity.TOP,
                  backgroundColor: Colors.red,
                  textColor: Colors.white,
                );
              },

              child: Text("Show Error Toast"),
            ),
          ],
        ),
      ),
    );
  }
}