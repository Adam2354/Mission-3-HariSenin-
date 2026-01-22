// 🎯 Mission 3 Case 1: The Forgetful Friend
// 👤 Reviewed by: Rois Khoiron
// 📅 Date: 2026-01-22

void main() {
  // ✅ Good structure! Using List<Map> as requested.
  List<Map<String, dynamic>> teman = [
    {'nama': 'Budi', 'ultah': '2000-01-15'},
    {'nama': 'Siti', 'ultah': '2005-01-20'},
    {'nama': 'Andi', 'ultah': null}, 
    {'nama':  'Dewi', 'ultah': '2006-03-10'}, 
    {'nama':  'Roni', 'ultah': ''}, 
  ];

  // 🕒 Correct usage of DateTime.now() to get current context.
  DateTime now = DateTime.now();
  int bulanSekarang = now.month;
  int tahunSekarang = now.year;

  print('📋 DAFTAR ULANG TAHUN BULAN JANUARI:');
  
  int counter = 0;

  for (var orang in teman) {
    String nama = orang['nama'];
    // 🛡️ Great use of explicit typing and nullable string here!
    String? ultah = orang['ultah'];

    // ✨ Excellent validation logic!
    // ⚠️ Note: Watch out for the whitespace typo `ultah. isEmpty` -> `ultah.isEmpty`.
    if (ultah == null || ultah. isEmpty) {
      print('- Data $nama tidak lengkap, dilewati...');
      continue; // 🔄 Nice use of continue to skip invalid iterations.
    }

    DateTime tanggalLahir = DateTime.parse(ultah);
    
    if (tanggalLahir.month == bulanSekarang) {
      counter++;
      
      // 🧮 Good age calculation logic.
      int umur = tahunSekarang - tanggalLahir.year;
      
      print('$counter. Risers $nama: Wah, lagi ultah nih! Umurnya sekarang $umur tahun.');
    }
  }

  print('------------------------------------------');
  print('(Halo Adam total ada $counter teman yang harus kamu hubungi nih!)');
}