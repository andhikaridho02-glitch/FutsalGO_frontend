import 'package:equatable/equatable.dart';

enum TiketStatus {
  menungguPembayaran,
  aktif,
  digunakan,
  dibatalkan,
  selesai,
}

extension TiketStatusX on TiketStatus {
  String get label {
    switch (this) {
      case TiketStatus.menungguPembayaran:
        return 'Menunggu Bayar';
      case TiketStatus.aktif:
        return 'Aktif';
      case TiketStatus.digunakan:
        return 'Sudah Check-In';
      case TiketStatus.dibatalkan:
        return 'Dibatalkan';
      case TiketStatus.selesai:
        return 'Selesai';
    }
  }

  String get apiValue {
    switch (this) {
      case TiketStatus.menungguPembayaran:
        return 'menunggu_pembayaran';
      case TiketStatus.aktif:
        return 'aktif';
      case TiketStatus.digunakan:
        return 'digunakan';
      case TiketStatus.dibatalkan:
        return 'dibatalkan';
      case TiketStatus.selesai:
        return 'selesai';
    }
  }

  static TiketStatus fromApi(String? value) {
    switch ((value ?? '').toLowerCase()) {
      case 'menunggu_pembayaran':
      case 'pending':
        return TiketStatus.menungguPembayaran;
      case 'aktif':
      case 'confirmed':
      case 'paid':
        return TiketStatus.aktif;
      case 'digunakan':
      case 'checked_in':
      case 'used':
        return TiketStatus.digunakan;
      case 'dibatalkan':
      case 'cancelled':
      case 'canceled':
        return TiketStatus.dibatalkan;
      case 'selesai':
      case 'completed':
        return TiketStatus.selesai;
      default:
        return TiketStatus.menungguPembayaran;
    }
  }
}

class TiketEntity extends Equatable {
  final String id;
  final String kodeBooking;
  final String qrToken;
  final String namaVenue;
  final String namaLapangan;
  final DateTime tanggalMain;
  final String jamMulai;
  final String jamSelesai;
  final int totalHarga;
  final TiketStatus status;
  final String? namaPemesan;
  final String? alasanBatal;
  final DateTime? waktuScan;

  const TiketEntity({
    required this.id,
    required this.kodeBooking,
    required this.qrToken,
    required this.namaVenue,
    required this.namaLapangan,
    required this.tanggalMain,
    required this.jamMulai,
    required this.jamSelesai,
    required this.totalHarga,
    required this.status,
    this.namaPemesan,
    this.alasanBatal,
    this.waktuScan,
  });

  bool get bisaBatal =>
      status == TiketStatus.menungguPembayaran || status == TiketStatus.aktif;

  bool get bisaTampilkanQr =>
      status == TiketStatus.aktif || status == TiketStatus.digunakan;

  TiketEntity copyWith({
    String? id,
    String? kodeBooking,
    String? qrToken,
    String? namaVenue,
    String? namaLapangan,
    DateTime? tanggalMain,
    String? jamMulai,
    String? jamSelesai,
    int? totalHarga,
    TiketStatus? status,
    String? namaPemesan,
    String? alasanBatal,
    DateTime? waktuScan,
  }) {
    return TiketEntity(
      id: id ?? this.id,
      kodeBooking: kodeBooking ?? this.kodeBooking,
      qrToken: qrToken ?? this.qrToken,
      namaVenue: namaVenue ?? this.namaVenue,
      namaLapangan: namaLapangan ?? this.namaLapangan,
      tanggalMain: tanggalMain ?? this.tanggalMain,
      jamMulai: jamMulai ?? this.jamMulai,
      jamSelesai: jamSelesai ?? this.jamSelesai,
      totalHarga: totalHarga ?? this.totalHarga,
      status: status ?? this.status,
      namaPemesan: namaPemesan ?? this.namaPemesan,
      alasanBatal: alasanBatal ?? this.alasanBatal,
      waktuScan: waktuScan ?? this.waktuScan,
    );
  }

  @override
  List<Object?> get props => [
        id,
        kodeBooking,
        qrToken,
        namaVenue,
        namaLapangan,
        tanggalMain,
        jamMulai,
        jamSelesai,
        totalHarga,
        status,
        namaPemesan,
        alasanBatal,
        waktuScan,
      ];
}
