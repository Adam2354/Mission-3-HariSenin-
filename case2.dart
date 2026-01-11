class BankAccount {

  String namaPemilik;
  double saldo;

  BankAccount(this.namaPemilik, this.saldo);

  void setor(double jumlah) {
    saldo += jumlah;
    print('Setor tunai: Rp ${jumlah.toStringAsFixed(1)} -> Sukses!');
    print('Saldo sekarang: Rp ${saldo. toStringAsFixed(1)}');
  }

  void tarik(double jumlah) {
    if (jumlah > saldo) {
      double kurang = jumlah - saldo;
      print('⚠️  GAGAL: Maaf, saldo kamu kurang Rp ${kurang.toStringAsFixed(1)} lagi nih!');
    } else {

      saldo -= jumlah;
      print('Tarik tunai: Rp ${jumlah.toStringAsFixed(1)} -> Sukses!');
      print('Saldo tersisa: Rp ${saldo.toStringAsFixed(1)}');
    }
  }
}


void main() {
  // Buat objek nasabah
  BankAccount nasabah = BankAccount('MR.ADAM', 9000000.0);

  print('💰 Halo ${nasabah.namaPemilik}!');
  print('Saldo awal:  Rp ${nasabah.saldo.toStringAsFixed(1)}');

  nasabah.setor(1000000.0);

  nasabah.tarik(2000000.0);
}