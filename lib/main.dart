import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'login_page.dart';
import 'home_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isLogin = false;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    checkLogin();
  }

  Future checkLogin() async {
    SharedPreferences pref = await SharedPreferences.getInstance();

    bool login = pref.getBool("isLogin") ?? false;

    setState(() {
      isLogin = login;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return MaterialApp(
        home: Scaffold(body: Center(child: CircularProgressIndicator())),
      );
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: isLogin ? HomePage() : LoginPage(),
    );
  }
}
