import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'login_page.dart';

class HomePage extends StatelessWidget {
  Future logout(BuildContext context) async {
    SharedPreferences pref = await SharedPreferences.getInstance();

    pref.setBool("isLogin", false);

    Navigator.pushReplacement(
      context,

      MaterialPageRoute(builder: (context) => LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Main Menu"),

        actions: [
          IconButton(
            onPressed: () {
              logout(context);
            },

            icon: Icon(Icons.logout),
          ),
        ],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Icon(Icons.home, size: 100, color: Colors.green),

            SizedBox(height: 20),

            Text(
              "Selamat Datang",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            Text("Anda berhasil login", style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
