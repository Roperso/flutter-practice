abstract class KonversiEvent {}

class HitungKonversi extends KonversiEvent {

  final double rupiah;
  final int jenis;

  HitungKonversi(this.rupiah, this.jenis);
}