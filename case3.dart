void main() {
  String kata = "RADAR";
  print('Analisis Setiap Kata: "$kata"');
  String kataKecil = kata.toLowerCase();
  String kataBalik = kataKecil. split('').reversed.join('');

  // 4. Bandingkan kata asli dengan kata yang sudah dibalik. Jika sama, maka Palindrome.
  String statusPalindrome = (kataKecil == kataBalik) ? 'IYA!' : 'BUKAN! ';
  print('- Status Palindrome: $statusPalindrome');

  int jumlahVokal = 0;
  List<String> vokal = ['a', 'i', 'u', 'e', 'o'];

  for (int i = 0; i < kataKecil.length; i++) {
    String huruf = kataKecil[i];

    if (vokal.contains(huruf)) {
      jumlahVokal++;
    }
  }

  print('- Jumlah Huruf Vokal: $jumlahVokal');
}