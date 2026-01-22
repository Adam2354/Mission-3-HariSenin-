// 🎯 Mission 3 Case 3: The Word Detective
// 👤 Reviewed by: Rois Khoiron
// 📅 Date: 2026-01-22

void main() {
  // ✅ Variabel kata sudah dideklarasikan dengan benar.
  String kata = "RADAR";
  print('Analisis Setiap Kata: "$kata"');
  // 🔤 Konversi ke huruf kecil untuk perbandingan case-insensitive.
  String kataKecil = kata.toLowerCase();
  // ⚠️ Typo kecil: Ada spasi sebelum `split`. Sebaiknya `kataKecil.split` tanpa spasi.
  String kataBalik = kataKecil. split('').reversed.join('');

  // 🎯 Logika palindrome sudah tepat menggunakan ternary operator.
  String statusPalindrome = (kataKecil == kataBalik) ? 'IYA!' : 'BUKAN! ';
  print('- Status Palindrome: $statusPalindrome');

  // 🔢 Inisialisasi counter untuk menghitung vokal.
  int jumlahVokal = 0;
  // 📝 List vokal sudah lengkap dan sesuai.
  List<String> vokal = ['a', 'i', 'u', 'e', 'o'];

  // 🔄 Looping untuk menghitung vokal sudah efisien.
  for (int i = 0; i < kataKecil.length; i++) {
    String huruf = kataKecil[i];

    // ✅ Menggunakan `.contains()` untuk cek apakah huruf adalah vokal.
    if (vokal.contains(huruf)) {
      jumlahVokal++;
    }
  }

  print('- Jumlah Huruf Vokal: $jumlahVokal');
}