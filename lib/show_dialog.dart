import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DialogPage(),
    );
  }
}

class DialogPage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Flutter Dialog"),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            ElevatedButton(
              onPressed: () {

                showDialog(
                  context: context,
                  builder: (context) {

                    return AlertDialog(
                      title: Text("Material Dialog"),
                      content: Text("Apakah anda yakin?"),

                      actions: [

                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },

                          child: Text("Batal"),
                        ),

                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },

                          child: Text("OK"),
                        ),
                      ],
                    );
                  },
                );
              },

              child: Text("Show Material Dialog"),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {

                showDialog(
                  context: context,
                  builder: (context) {

                    return CupertinoAlertDialog(
                      title: Text("Cupertino Dialog"),
                      content: Text("Dialog gaya iOS"),

                      actions: [

                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },

                          child: Text("Close"),
                        )
                      ],
                    );
                  },
                );
              },

              child: Text("Show Cupertino Dialog"),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {

                late Timer timer;

                showDialog(
                  context: context,
                  barrierDismissible: false,

                  builder: (context) {

                    timer = Timer(
                      Duration(seconds: 3),
                      () {
                        Navigator.pop(context);
                      },
                    );

                    return AlertDialog(
                      content: Row(
                        children: [

                          CircularProgressIndicator(),

                          SizedBox(width: 20),

                          Text("Loading...")
                        ],
                      ),
                    );
                  },
                ).then((value) {
                  if (timer.isActive) {
                    timer.cancel();
                  }
                });
              },

              child: Text("Show Loading Dialog"),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {

                showDialog(
                  context: context,
                  builder: (context) {

                    return SimpleDialog(
                      title: Text("Pilih Menu"),

                      children: [

                        SimpleDialogOption(
                          onPressed: () {
                            Navigator.pop(context);
                          },

                          child: Text("Menu 1"),
                        ),

                        SimpleDialogOption(
                          onPressed: () {
                            Navigator.pop(context);
                          },

                          child: Text("Menu 2"),
                        ),

                        SimpleDialogOption(
                          onPressed: () {
                            Navigator.pop(context);
                          },

                          child: Text("Menu 3"),
                        ),
                      ],
                    );
                  },
                );
              },

              child: Text("Show Simple Dialog"),
            ),
          ],
        ),
      ),
    );
  }
}