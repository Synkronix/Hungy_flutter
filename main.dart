// NIM: 607012500067 | Kelas: C | Variasi: L-ganjil

class KendaraanTidakTersediaException implements Exception {
  String msg;
  KendaraanTidakTersediaException(this.msg);
  @override
  String toString() => msg;
}

class SimTidakSesuaiException implements Exception {
  String msg;
  SimTidakSesuaiException(this.msg);
  @override
  String toString() => msg;
}

class DurasiTidakValidException implements Exception {
  String msg;
  DurasiTidakValidException(this.msg);
  @override
  String toString() => msg;
}

class MuatanBerlebihException implements Exception {
  String msg;
  MuatanBerlebihException(this.msg);
  @override
  String toString() => msg;
}

class TanggalTidakValidException implements Exception {
  String msg;
  TanggalTidakValidException(this.msg);
  @override
  String toString() => msg;
}

mixin Perawatan {
  int kilometerCounter = 0;
  void jadwalServis() {
    print("  📅 Jadwal servis ditentukan berdasarkan kilometer");
  }
}

abstract class Kendaraan {
  final String platNomor;
  final String merek;
  final double tarifPerHari;
  bool _tersedia;

  Kendaraan({
    this.platNomor,
    this.merek,
    this.tarifPerHari,
    bool tersedia = true,
  }) : _tersedia = tersedia;

  bool get tersedia => _tersedia;
  set tersedia(bool value) => _tersedia = value;

  double biayaSewa(int hari);

  @override
  String toString() => "[$platNomor] $merek - Rp${tarifPerHari.toStringAsFixed(0)}/hari";
}

class Mobil extends Kendaraan with Perawatan {
  bool denganSopir;

  Mobil({
    String platNomor,
    String merek,
    double tarifPerHari,
    this.denganSopir = false,
  }) : super(
          platNomor: platNomor,
          merek: merek,
          tarifPerHari: tarifPerHari,
        );

  @override
  double biayaSewa(int hari) {
    double biaya = tarifPerHari * hari;
    if (denganSopir) {
      biaya += 100000 * hari;
    }
    return biaya;
  }

  @override
  String toString() => "${super.toString()} (Mobil${denganSopir ? ' + Sopir' : ''})";
}

class Motor extends Kendaraan {
  Motor({
    String platNomor,
    String merek,
    double tarifPerHari,
  }) : super(platNomor: platNomor, merek: merek, tarifPerHari: tarifPerHari);

  @override
  double biayaSewa(int hari) {
    double biaya = tarifPerHari * hari;
    if (hari >= 7) {
      biaya *= 0.85;
    }
    return biaya;
  }

  @override
  String toString() => "${super.toString()} (Motor)";
}

class Bus extends Kendaraan with Perawatan {
  int kapasitasPenumpang;

  Bus({
    String platNomor,
    String merek,
    double tarifPerHari,
    this.kapasitasPenumpang = 40,
  }) : super(platNomor: platNomor, merek: merek, tarifPerHari: tarifPerHari);

  @override
  double biayaSewa(int hari) {
    double biaya;
    if (hari < 2) {
      biaya = tarifPerHari * 2;
    } else {
      biaya = tarifPerHari * hari;
      biaya += kapasitasPenumpang * 50000;
    }
    return biaya;
  }

  @override
  String toString() => "${super.toString()} (Bus $kapasitasPenumpang tempat)";
}

class Truk extends Kendaraan with Perawatan {
  double muatanTon;
  final double kapasitasMuatan = 10.0;

  Truk({
    String platNomor,
    String merek,
    double tarifPerHari,
    this.muatanTon = 0,
  }) : super(platNomor: platNomor, merek: merek, tarifPerHari: tarifPerHari);

  void setMuatan(double ton) {
    if (ton > kapasitasMuatan) {
      throw MuatanBerlebihException("Muatan $ton ton melebihi kapasitas $kapasitasMuatan ton");
    }
    muatanTon = ton;
  }

  @override
  double biayaSewa(int hari) {
    double biaya = tarifPerHari * hari;
    biaya += muatanTon * 150000 * hari;
    return biaya;
  }

  @override
  String toString() => "${super.toString()} (Truk ${muatanTon}ton)";
}

class Pelanggan {
  final String nama;
  final String _nomorSim;
  final String jenisSim;

  Pelanggan({
    this.nama,
    String nomorSim,
    this.jenisSim,
  }) : _nomorSim = nomorSim {
    if (_nomorSim.length < 12) {
      throw SimTidakSesuaiException("Nomor SIM $nama minimal 12 karakter");
    }
  }

  String get nomorSim => _nomorSim;

  bool cekSimValid(String jenisKendaraan) {
    if (jenisKendaraan.contains('Mobil')) return true;
    if (jenisKendaraan.contains('Motor')) return jenisSim == 'A';
    if (jenisKendaraan.contains('Bus')) return jenisSim == 'B';
    if (jenisKendaraan.contains('Truk')) return jenisSim == 'B';
    return false;
  }

  @override
  String toString() => "$nama (SIM $jenisSim)";
}

class Transaksi {
  final int id;
  final Pelanggan pelanggan;
  final Kendaraan kendaraan;
  final DateTime tanggalSewa;
  final DateTime tanggalKembaliRencana;
  DateTime tanggalKembaliAktual;
  double biaya = 0;
  double denda = 0;
  bool berhasil = false;

  Transaksi({
    this.id,
    this.pelanggan,
    this.kendaraan,
    this.tanggalSewa,
    this.tanggalKembaliRencana,
  });

  double hitungDenda() {
    if (tanggalKembaliAktual == null) return 0;
    final hariTerlambat = tanggalKembaliAktual.difference(tanggalKembaliRencana).inDays;
    if (hariTerlambat > 0) {
      denda = kendaraan.tarifPerHari * 1.5 * hariTerlambat;
    }
    return denda;
  }

  @override
  String toString() => "Trx#$id: ${kendaraan.platNomor} → ${pelanggan.nama}";
}

class RentalService {
  final Map<String, Kendaraan> daftarKendaraan = {};
  final Set<String> platYangDisewa = {};
  final List<Transaksi> riwayatTransaksi = [];
  final List<String> logError = [];
  int transaksiCounter = 0;

  void tambahKendaraan(Kendaraan k) => daftarKendaraan[k.platNomor] = k;

  List<Kendaraan> daftarTersedia() {
    return daftarKendaraan.values
        .where((k) => k.tersedia && !platYangDisewa.contains(k.platNomor))
        .toList();
  }

  Transaksi penyewaanKendaraan({
    Pelanggan pelanggan,
    String platNomor,
    DateTime tanggalSewa,
    DateTime tanggalKembali,
  }) {
    transaksiCounter++;
    try {
      final k = daftarKendaraan[platNomor];
      if (k == null) throw KendaraanTidakTersediaException("Plat $platNomor tidak ada");
      if (tanggalKembali.isBefore(tanggalSewa)) throw TanggalTidakValidException("Tanggal salah: kembali < sewa");
      if (!k.tersedia) throw KendaraanTidakTersediaException("Sedang disewa");
      if (!pelanggan.cekSimValid(k.runtimeType.toString())) throw SimTidakSesuaiException("SIM tidak cocok");

      final hari = tanggalKembali.difference(tanggalSewa).inDays;
      final durasi = hari > 0 ? hari : 1;

      final t = Transaksi(
        id: transaksiCounter,
        pelanggan: pelanggan,
        kendaraan: k,
        tanggalSewa: tanggalSewa,
        tanggalKembaliRencana: tanggalKembali,
      );

      t.biaya = k.biayaSewa(durasi);
      t.tanggalKembaliAktual = tanggalKembali;
      t.hitungDenda();
      t.berhasil = true;

      k.tersedia = false;
      platYangDisewa.add(platNomor);
      riwayatTransaksi.add(t);
      return t;
    } catch (e) {
      logError.add("[Trx#$transaksiCounter] $e");
      rethrow;
    } finally {
      print("    ⚙️  Status armada: ${daftarTersedia().length} tersedia");
    }
  }

  void laporan() {
    print("\n📊 LAPORAN RENTAL SERVICE");
    print("=" * 60);
    print("\n✅ Transaksi Berhasil (${riwayatTransaksi.where((t) => t.berhasil).length}):");
    riwayatTransaksi.where((t) => t.berhasil).forEach((t) {
      print("  $t | Biaya: Rp${t.biaya.toStringAsFixed(0)}");
      if (t.denda > 0) print("    Denda: Rp${t.denda.toStringAsFixed(0)}");
    });
    
    if (logError.isNotEmpty) {
      print("\n❌ Transaksi Gagal (${logError.length}):");
      logError.forEach((e) => print("  $e"));
    }

    print("\n💰 Total Pendapatan per Jenis:");
    final map = <String, double>{};
    for (var t in riwayatTransaksi.where((t) => t.berhasil)) {
      final j = t.kendaraan.runtimeType.toString();
      map[j] = (map[j] ?? 0) + t.biaya + t.denda;
    }
    map.forEach((k, v) => print("  $k: Rp${v.toStringAsFixed(0)}"));
  }
}

void main() {
  print("🚗 RENTAL KENDARAAN - 607012500067 (Laki-laki, Ganjil)");
  print("=" * 60);
  
  final s = RentalService();
  s.tambahKendaraan(Mobil(platNomor: "B 1234 ABC", merek: "Avanza", tarifPerHari: 500000));
  s.tambahKendaraan(Motor(platNomor: "B 2024 AKU", merek: "CB150", tarifPerHari: 150000));
  s.tambahKendaraan(Truk(platNomor: "B 8888 TRK", merek: "Isuzu", tarifPerHari: 1500000));

  print("\n📍 Kendaraan Tersedia:");
  s.daftarTersedia().forEach((k) => print("  • $k"));

  final budi = Pelanggan(nama: "Budi", nomorSim: "1234567890123", jenisSim: "B");
  final andi = Pelanggan(nama: "Andi", nomorSim: "9876543210123", jenisSim: "A");

  print("\n🎫 TRANSAKSI:");

  // 1. Sukses Mobil
  print("\n1. Sewa Mobil:");
  try {
    final t1 = s.penyewaanKendaraan(
      pelanggan: budi,
      platNomor: "B 1234 ABC",
      tanggalSewa: DateTime(2026, 10, 1),
      tanggalKembali: DateTime(2026, 10, 4),
    );
    print("   ✅ Berhasil: $t1 (Biaya: Rp${t1.biaya.toStringAsFixed(0)})");
  } catch (e) { print("   ❌ Gagal: $e"); }

  // 2. Sukses Motor
  print("\n2. Sewa Motor:");
  try {
    final t2 = s.penyewaanKendaraan(
      pelanggan: andi,
      platNomor: "B 2024 AKU",
      tanggalSewa: DateTime(2026, 10, 1),
      tanggalKembali: DateTime(2026, 10, 8),
    );
    print("   ✅ Berhasil: $t2 (Biaya: Rp${t2.biaya.toStringAsFixed(0)})");
  } catch (e) { print("   ❌ Gagal: $e"); }

  // 3. Sukses Truk
  print("\n3. Sewa Truk:");
  try {
    final t = s.daftarKendaraan["B 8888 TRK"] as Truk;
    t.setMuatan(4.0);
    final t3 = s.penyewaanKendaraan(
      pelanggan: budi,
      platNomor: "B 8888 TRK",
      tanggalSewa: DateTime(2026, 10, 1),
      tanggalKembali: DateTime(2026, 10, 3),
    );
    print("   ✅ Berhasil: $t3 (Biaya: Rp${t3.biaya.toStringAsFixed(0)})");
  } catch (e) { print("   ❌ Gagal: $e"); }

  // 4. Gagal SIM tidak sesuai
  print("\n4. Gagal - SIM tidak cocok:");
  try {
    s.penyewaanKendaraan(
      pelanggan: budi,
      platNomor: "B 2024 AKU",
      tanggalSewa: DateTime(2026, 10, 10),
      tanggalKembali: DateTime(2026, 10, 12),
    );
  } catch (e) { print("   ❌ Gagal terdeteksi: $e"); }

  // 5. Gagal Tanggal salah
  print("\n5. Gagal - Tanggal kembali sebelum sewa:");
  try {
    s.penyewaanKendaraan(
      pelanggan: budi,
      platNomor: "B 8888 TRK",
      tanggalSewa: DateTime(2026, 10, 10),
      tanggalKembali: DateTime(2026, 10, 5),
    );
  } catch (e) { print("   ❌ Gagal terdeteksi: $e"); }

  s.laporan();
}
