import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BottomNavPage(),
    );
  }
}

class BottomNavPage extends StatefulWidget {
  @override
  State<BottomNavPage> createState() => _BottomNavPageState();
}

class _BottomNavPageState extends State<BottomNavPage> {
  int selectedIndex = 0;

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

  void onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Bottom Navigation Profile"),
        centerTitle: true,
      ),

      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              CircleAvatar(
                radius: 80,
                backgroundImage: AssetImage(teman[selectedIndex]['gambar']!),
              ),

              SizedBox(height: 20),

              Text(
                teman[selectedIndex]['nama']!,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 10),

              Text(
                "NIM : ${teman[selectedIndex]['nim']!}",
                style: TextStyle(fontSize: 18),
              ),

              SizedBox(height: 10),

              Text(
                "Kelas : ${teman[selectedIndex]['kelas']!}",
                style: TextStyle(fontSize: 18),
              ),

              SizedBox(height: 10),

              Text(
                "Alamat : ${teman[selectedIndex]['alamat']!}",
                style: TextStyle(fontSize: 18),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,

        onTap: onItemTapped,

        type: BottomNavigationBarType.fixed,

        selectedItemColor: Colors.blue,

        unselectedItemColor: Colors.grey,

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Teman 1"),

          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Teman 2",
          ),

          BottomNavigationBarItem(icon: Icon(Icons.face), label: "Teman 3"),

          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle),
            label: "Teman 4",
          ),

          BottomNavigationBarItem(icon: Icon(Icons.people), label: "Teman 5"),
        ],
      ),
    );
  }
}
