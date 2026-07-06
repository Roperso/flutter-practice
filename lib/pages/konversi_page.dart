import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../bloc/konversi_bloc.dart';
import '../bloc/konversi_event.dart';
import '../bloc/konversi_state.dart';

class KonversiPage extends StatefulWidget {

  @override
  State<KonversiPage> createState() =>
      _KonversiPageState();
}

class _KonversiPageState
    extends State<KonversiPage> {

  TextEditingController rupiah =
      TextEditingController();

  int radio = 0;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Konversi Mata Uang BLoC"),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            BlocBuilder<KonversiBloc, KonversiState>(
              builder: (context, state) {

                return Column(

                  children: [

                    Icon(
                      Icons.currency_exchange,
                      size: 80,
                      color: Colors.green,
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "${state.mataUang} : ${state.hasil.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 30),

            TextField(

              controller: rupiah,

              keyboardType: TextInputType.number,

              decoration: const InputDecoration(
                labelText: "Masukkan Rupiah",
                border: OutlineInputBorder(),
              ),
            ),

            RadioListTile(
              title: const Text("USD"),
              value: 1,
              groupValue: radio,
              onChanged: (v) {
                setState(() {
                  radio = v!;
                });
              },
            ),

            RadioListTile(
              title: const Text("EURO"),
              value: 2,
              groupValue: radio,
              onChanged: (v) {
                setState(() {
                  radio = v!;
                });
              },
            ),

            RadioListTile(
              title: const Text("RINGGIT"),
              value: 3,
              groupValue: radio,
              onChanged: (v) {
                setState(() {
                  radio = v!;
                });
              },
            ),

            RadioListTile(
              title: const Text("YEN"),
              value: 4,
              groupValue: radio,
              onChanged: (v) {
                setState(() {
                  radio = v!;
                });
              },
            ),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(

                onPressed: () {

                  if (rupiah.text.isEmpty || radio == 0) {

                    Fluttertoast.showToast(
                      msg: "Lengkapi data terlebih dahulu",
                    );

                    return;
                  }

                  BlocProvider.of<KonversiBloc>(context).add(

                    HitungKonversi(
                      double.parse(rupiah.text),
                      radio,
                    ),
                  );
                },

                child: const Text("Konversi"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}