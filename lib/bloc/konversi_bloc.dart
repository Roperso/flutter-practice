import 'package:flutter_bloc/flutter_bloc.dart';

import 'konversi_event.dart';
import 'konversi_state.dart';

class KonversiBloc
    extends Bloc<KonversiEvent, KonversiState> {

  KonversiBloc()
      : super(
          KonversiState(
            hasil: 0,
            mataUang: "",
          ),
        ) {

    on<HitungKonversi>((event, emit) {

      double hasil = 0;
      String mataUang = "";

      if (event.jenis == 1) {

        hasil = event.rupiah / 16000;
        mataUang = "USD";

      } else if (event.jenis == 2) {

        hasil = event.rupiah / 17500;
        mataUang = "EURO";

      } else if (event.jenis == 3) {

        hasil = event.rupiah / 3400;
        mataUang = "RINGGIT";

      } else {

        hasil = event.rupiah / 110;
        mataUang = "YEN";
      }

      emit(
        KonversiState(
          hasil: hasil,
          mataUang: mataUang,
        ),
      );
    });
  }
}