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
      home: KonversiUangPage(),
    );
  }
}

class KonversiUangPage extends StatefulWidget {

  @override
  State<KonversiUangPage> createState() =>
      _KonversiUangPageState();
}

class _KonversiUangPageState
    extends State<KonversiUangPage> {

  double hasilKonversi = 0;
  String textRupiah = "";
  String jenis = "";
  int radioValue = 0;

  void hitungKonversi() {

    if (textRupiah.isEmpty) {

      Fluttertoast.showToast(
        msg: "Masukkan nominal Rupiah",
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );

      return;
    }

    double rupiah = double.parse(textRupiah);

    if (radioValue == 1) {

      setState(() {

        jenis = "USD";
        hasilKonversi = rupiah / 16000;
      });

    } else if (radioValue == 2) {

      setState(() {

        jenis = "EURO";
        hasilKonversi = rupiah / 17500;
      });

    } else if (radioValue == 3) {

      setState(() {

        jenis = "RINGGIT";
        hasilKonversi = rupiah / 3400;
      });

    } else if (radioValue == 4) {

      setState(() {

        jenis = "YEN";
        hasilKonversi = rupiah / 110;
      });

    } else {

      Fluttertoast.showToast(
        msg: "Pilih mata uang terlebih dahulu",
        backgroundColor: Colors.orange,
        textColor: Colors.white,
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Konversi Mata Uang"),
        centerTitle: true,
      ),

      body: Column(

        children: [

          Expanded(

            flex: 1,

            child: Container(

              width: double.infinity,

              color: Colors.green[100],

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [

                  Icon(
                    Icons.currency_exchange,
                    size: 90,
                    color: Colors.green,
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Hasil Konversi",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.green[900],
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "$jenis : ${hasilKonversi.toStringAsFixed(2)}",
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Expanded(

            flex: 3,

            child: Container(

              width: double.infinity,

              color: Colors.blue[100],

              child: SingleChildScrollView(

                child: Container(

                  margin: EdgeInsets.all(20),

                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      Text(
                        "Masukkan Nilai Rupiah",
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.blue[900],
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 10),

                      TextField(

                        onChanged: (value) {
                          textRupiah = value;
                        },

                        keyboardType:
                            TextInputType.number,

                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          hintText: "Contoh : 100000",
                        ),
                      ),

                      SizedBox(height: 25),

                      Text(
                        "Pilih Mata Uang",
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.blue[900],
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Row(
                        children: [

                          Radio(
                            value: 1,
                            groupValue: radioValue,

                            onChanged: (value) {

                              setState(() {
                                radioValue = 1;
                              });
                            },
                          ),

                          Text("USD"),
                        ],
                      ),

                      Row(
                        children: [

                          Radio(
                            value: 2,
                            groupValue: radioValue,

                            onChanged: (value) {

                              setState(() {
                                radioValue = 2;
                              });
                            },
                          ),

                          Text("EURO"),
                        ],
                      ),

                      Row(
                        children: [

                          Radio(
                            value: 3,
                            groupValue: radioValue,

                            onChanged: (value) {

                              setState(() {
                                radioValue = 3;
                              });
                            },
                          ),

                          Text("RINGGIT"),
                        ],
                      ),

                      Row(
                        children: [

                          Radio(
                            value: 4,
                            groupValue: radioValue,

                            onChanged: (value) {

                              setState(() {
                                radioValue = 4;
                              });
                            },
                          ),

                          Text("YEN"),
                        ],
                      ),

                      SizedBox(height: 20),

                      Center(

                        child: SizedBox(

                          width: 180,
                          height: 50,

                          child: ElevatedButton(

                            onPressed: () {
                              hitungKonversi();
                            },

                            style: ElevatedButton.styleFrom(
                              shape:
                                  RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(20),
                              ),
                            ),

                            child: Text(
                              "Konversi",
                              style: TextStyle(
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}