import 'dart:io';

/// Satu baris data mata kuliah.
typedef MataKuliah = ({String nama, int sks, String nilai});

/// Membaca satu baris input dengan label, hasilnya sudah di-trim.
String baca(String label) {
  stdout.write('$label : ');
  return (stdin.readLineSync() ?? '').trim();
}

/// Validasi SKS: harus angka 1-6. Melempar FormatException bila tidak valid.
int validasiSks(String teks) {
  final sks = int.tryParse(teks);
  if (sks == null || sks < 1 || sks > 6) {
    throw FormatException('SKS harus berupa angka 1-6, bukan "$teks".');
  }
  return sks;
}

/// Validasi nilai huruf: A-E (tidak peka huruf besar/kecil).
/// Melempar FormatException bila tidak valid.
String validasiNilai(String teks) {
  final huruf = teks.toUpperCase();
  if (!const {'A', 'B', 'C', 'D', 'E'}.contains(huruf)) {
    throw FormatException('Nilai harus A, B, C, D, atau E, bukan "$teks".');
  }
  return huruf;
}

/// Mengubah nilai huruf menjadi bobot (skala contoh A=4 ... E=0).
int bobot(String huruf) => switch (huruf) {
      'A' => 4,
      'B' => 3,
      'C' => 2,
      'D' => 1,
      'E' => 0,
      _ => throw FormatException('Nilai "$huruf" tidak dikenal.'),
    };

/// Total SKS dari seluruh mata kuliah (fold).
int jumlahSks(List<MataKuliah> data) =>
    data.fold<int>(0, (sum, mk) => sum + mk.sks);

/// IP = jumlah (SKS x bobot) dibagi jumlah SKS (fold).
double hitungIp(List<MataKuliah> data) {
  final totalSks = jumlahSks(data);
  if (totalSks == 0) return 0;
  final totalMutu =
      data.fold<int>(0, (sum, mk) => sum + mk.sks * bobot(mk.nilai));
  return totalMutu / totalSks;
}

/// Predikat berdasarkan IP (switch expression + relational pattern).
String predikat(double ip) => switch (ip) {
      >= 3.5 => 'Sangat Memuaskan',
      >= 3.0 => 'Memuaskan',
      >= 2.0 => 'Cukup',
      _ => 'Kurang',
    };

/// Higher-order function: menerima fungsi [syarat] untuk menyaring data.
List<MataKuliah> saring(
  List<MataKuliah> data,
  bool Function(MataKuliah) syarat,
) =>
    data.where(syarat).toList();

/// Mencetak KHS. Bila [urutkan] true, urut dari nilai tertinggi.
void cetakKhs(List<MataKuliah> data, {bool urutkan = false}) {
  final tampil = [...data]; // salinan, agar daftar asli tidak berubah
  if (urutkan) {
    // fungsi pembanding: bobot besar lebih dulu
    tampil.sort((a, b) => bobot(b.nilai).compareTo(bobot(a.nilai)));
  }

  print('');
  print('${'Mata Kuliah'.padRight(26)}${'SKS'.padLeft(4)}${'Nilai'.padLeft(7)}');
  print('-' * 37);
  for (final mk in tampil) {
    print('${mk.nama.padRight(26)}'
        '${mk.sks.toString().padLeft(4)}'
        '${mk.nilai.padLeft(7)}');
  }
  print('-' * 37);
}

void main() {
  final List<MataKuliah> data = [];

  print('Masukkan data mata kuliah. Kosongkan nama untuk selesai.');

  // Perulangan input: berhenti ketika nama dikosongkan.
  var selesai = false;
  while (!selesai) {
    final nama = baca('Nama MK');
    if (nama.isEmpty) {
      selesai = true;
      continue;
    }

    try {
      final sks = validasiSks(baca('SKS'));
      final nilai = validasiNilai(baca('Nilai'));
      data.add((nama: nama, sks: sks, nilai: nilai));
    } on FormatException catch (e) {
      // Input salah: data diabaikan, program tetap lanjut.
      print('Data diabaikan: ${e.message}');
    }
  }

  if (data.isEmpty) {
    print('Belum ada data mata kuliah yang valid.');
    return;
  }

  cetakKhs(data, urutkan: true);

  final ip = hitungIp(data);
  print('Total SKS : ${jumlahSks(data)}');
  print('IP        : ${ip.toStringAsFixed(2)} (${predikat(ip)})');

  // Mata kuliah dengan bobot < 2 (nilai D dan E)
  final perluDiperbaiki = saring(data, (mk) => bobot(mk.nilai) < 2);
  if (perluDiperbaiki.isNotEmpty) {
    final namaMk = perluDiperbaiki.map((mk) => mk.nama).join(', ');
    print('Perlu diperbaiki: $namaMk');
  }
}