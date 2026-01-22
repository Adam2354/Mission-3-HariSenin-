// 🎯 Mission 3 Case 2: Future CEO Banking
// 👤 Reviewed by: Rois Khoiron
// 📅 Date: 2026-01-22

class BankAccount {

  String namaPemilik;
  double saldo;

  // ✅ Bagus! Menggunakan shorthand constructor membuat kode lebih bersih.
  BankAccount(this.namaPemilik, this.saldo);

  void setor(double jumlah) {
    saldo += jumlah;
    print('Setor tunai: Rp ${jumlah.toStringAsFixed(1)} -> Sukses!');
    // ⚠️ Typo kecil: Ada spasi tambahan di `saldo. toStringAsFixed`. Sebaiknya dihapus agar lebih rapi.
    print('Saldo sekarang: Rp ${saldo. toStringAsFixed(1)}');
  }

  void tarik(double jumlah) {
    // 🛡️ Logika pengecekan sudah benar untuk mencegah penarikan melebihi saldo.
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
  // 🚀 Inisialisasi objek class sudah tepat.
  BankAccount nasabah = BankAccount('MR.ADAM', 9000000.0);

  print('💰 Halo ${nasabah.namaPemilik}!');
  print('Saldo awal:  Rp ${nasabah.saldo.toStringAsFixed(1)}');

  nasabah.setor(1000000.0);

  nasabah.tarik(2000000.0);
}