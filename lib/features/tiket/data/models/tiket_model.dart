import '../../domain/entities/tiket_entity.dart';

class TiketModel extends TiketEntity {
  const TiketModel({
    required super.id,
    required super.kodeBooking,
    required super.qrToken,
    required super.namaVenue,
    required super.namaLapangan,
    required super.tanggalMain,
    required super.jamMulai,
    required super.jamSelesai,
    required super.totalHarga,
    required super.status,
    super.namaPemesan,
    super.alasanBatal,
    super.waktuScan,
  });

  factory TiketModel.fromJson(Map<String, dynamic> json) {
    return TiketModel(
      id: (json['id'] ?? '').toString(),
      kodeBooking: (json['kode_booking'] ?? json['kodeBooking'] ?? '').toString(),
      qrToken: (json['qr_token'] ?? json['qrToken'] ?? '').toString(),
      namaVenue: (json['nama_venue'] ?? json['namaVenue'] ?? '').toString(),
      namaLapangan: (json['nama_lapangan'] ?? json['namaLapangan'] ?? '').toString(),
      tanggalMain: DateTime.tryParse(
            (json['tanggal_main'] ?? json['tanggalMain'] ?? '').toString(),
          ) ??
          DateTime.now(),
      jamMulai: (json['jam_mulai'] ?? json['jamMulai'] ?? '').toString(),
      jamSelesai: (json['jam_selesai'] ?? json['jamSelesai'] ?? '').toString(),
      totalHarga: int.tryParse(
            (json['total_harga'] ?? json['totalHarga'] ?? 0).toString(),
          ) ??
          0,
      status: TiketStatusX.fromApi(json['status']?.toString()),
      namaPemesan: (json['nama_pemesan'] ?? json['namaPemesan'])?.toString(),
      alasanBatal: (json['alasan_batal'] ?? json['alasanBatal'])?.toString(),
      waktuScan: json['waktu_scan'] != null
          ? DateTime.tryParse(json['waktu_scan'].toString())
          : null,
    );
  }

  factory TiketModel.fromEntity(TiketEntity entity) {
    return TiketModel(
      id: entity.id,
      kodeBooking: entity.kodeBooking,
      qrToken: entity.qrToken,
      namaVenue: entity.namaVenue,
      namaLapangan: entity.namaLapangan,
      tanggalMain: entity.tanggalMain,
      jamMulai: entity.jamMulai,
      jamSelesai: entity.jamSelesai,
      totalHarga: entity.totalHarga,
      status: entity.status,
      namaPemesan: entity.namaPemesan,
      alasanBatal: entity.alasanBatal,
      waktuScan: entity.waktuScan,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'kode_booking': kodeBooking,
      'qr_token': qrToken,
      'nama_venue': namaVenue,
      'nama_lapangan': namaLapangan,
      'tanggal_main': tanggalMain.toIso8601String(),
      'jam_mulai': jamMulai,
      'jam_selesai': jamSelesai,
      'total_harga': totalHarga,
      'status': status.apiValue,
      'nama_pemesan': namaPemesan,
      'alasan_batal': alasanBatal,
      'waktu_scan': waktuScan?.toIso8601String(),
    };
  }
}
