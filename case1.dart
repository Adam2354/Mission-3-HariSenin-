void main() {
  List<Map<String, dynamic>> teman = [
    {'nama': 'Budi', 'ultah': '2000-01-15'},
    {'nama': 'Siti', 'ultah': '2005-01-20'},
    {'nama': 'Andi', 'ultah': null}, 
    {'nama':  'Dewi', 'ultah': '2006-03-10'}, 
    {'nama':  'Roni', 'ultah': ''}, 
  ];

  DateTime now = DateTime.now();
  int bulanSekarang = now.month;
  int tahunSekarang = now.year;

  print('📋 DAFTAR ULANG TAHUN BULAN JANUARI:');
  
  int counter = 0;

  for (var orang in teman) {
    String nama = orang['nama'];
    String? ultah = orang['ultah'];

    if (ultah == null || ultah. isEmpty) {
      print('- Data $nama tidak lengkap, dilewati...');
      continue;
    }

    DateTime tanggalLahir = DateTime.parse(ultah);
    
    if (tanggalLahir.month == bulanSekarang) {
      counter++;
      
      int umur = tahunSekarang - tanggalLahir.year;
      
      print('$counter. Risers $nama: Wah, lagi ultah nih! Umurnya sekarang $umur tahun.');
    }
  }

  print('------------------------------------------');
  print('(Halo Adam total ada $counter teman yang harus kamu hubungi nih!)');
}