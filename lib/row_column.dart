import 'package:flutter/material.dart';

class RowColumn extends StatelessWidget {
  const RowColumn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Belajar Layout'),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                color: Colors.cyanAccent,
                child: const FlutterLogo(size: 60.0),
              ),
              Container(
                color: Colors.orangeAccent,
                child: const FlutterLogo(size: 60.0),
              ),
              Container(
                color: Colors.pinkAccent,
                child: const FlutterLogo(size: 60.0),
              ),
            ],
          ),
          Container(
            color: Colors.lightGreenAccent,
            child: const FlutterLogo(size: 60.0),
          ),
          Container(
            color: Colors.yellowAccent,
            child: const FlutterLogo(size: 60.0),
          ),
          Container(
            color: Colors.redAccent,
            child: const FlutterLogo(size: 60.0),
          ),
        ],
      ),
    );
  }
}