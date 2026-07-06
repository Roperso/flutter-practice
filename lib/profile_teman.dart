import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  final List<Map<String, String>> teman = [
    {
      "nama": "Alfa Dawaa S N R",
      "nim": "D112311001",
      "kelas": "TI 23",
      "alamat": "Aruman",
      "gambar": "assets/images/teman1.jpg",
    },
    {
      "nama": "M Ahyadi Yusuf",
      "nim": "D112311006",
      "kelas": "TI 23",
      "alamat": "Padalarang",
      "gambar": "assets/images/teman2.jpg",
    },
    {
      "nama": "Yesa Aradya P",
      "nim": "D112311010",
      "kelas": "TI 23",
      "alamat": "Ciburuy",
      "gambar": "assets/images/teman3.jpg",
    },
    {
      "nama": "Ridwan M Fauzi",
      "nim": "D112311007",
      "kelas": "TI 23",
      "alamat": "Sindangkerta",
      "gambar": "assets/images/teman4.jpg",
    },
    {
      "nama": "M Rifki Fauzi ",
      "nim": "D112311005",
      "kelas": "TI 23",
      "alamat": "Padalarang",
      "gambar": "assets/images/teman5.jpg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Daftar Profile Teman"), centerTitle: true),

      body: ListView.builder(
        itemCount: teman.length,

        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              showDialog(
                context: context,

                builder: (context) {
                  return AlertDialog(
                    title: Text(teman[index]['nama']!),

                    content: Column(
                      mainAxisSize: MainAxisSize.min,

                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundImage: AssetImage(teman[index]['gambar']!),
                        ),

                        SizedBox(height: 20),

                        Text("NIM : ${teman[index]['nim']!}"),

                        SizedBox(height: 10),

                        Text("Kelas : ${teman[index]['kelas']!}"),

                        SizedBox(height: 10),

                        Text("Alamat : ${teman[index]['alamat']!}"),
                      ],
                    ),

                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },

                        child: Text("Tutup"),
                      ),
                    ],
                  );
                },
              );
            },

            child: Card(
              margin: EdgeInsets.all(10),

              child: ListTile(
                leading: CircleAvatar(
                  backgroundImage: AssetImage(teman[index]['gambar']!),
                ),

                title: Text(teman[index]['nama']!),

                subtitle: Text(teman[index]['nim']!),

                trailing: Icon(Icons.arrow_forward_ios),
              ),
            ),
          );
        },
      ),
    );
  }
}
