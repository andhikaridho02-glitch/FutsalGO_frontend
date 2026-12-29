import '../../domain/entities/tiket_entity.dart';
import '../models/scan_result_model.dart';
import '../models/tiket_model.dart';

abstract class TiketRemoteDataSource {
  Future<List<TiketModel>> getMyBookings();

  Future<TiketModel> cancelBooking({
    required String bookingId,
    String? alasan,
  });

  Future<ScanResultModel> scanTiketQr({
    required String qrToken,
  });
}

/// Placeholder sementara menggunakan data dummy agar UI & BLoC bisa langsung
/// dijalankan dan dites sebelum repo Backend FutsalGO terhubung.
///
/// TODO(Adwa): Ganti implementasi method di bawah dengan HTTP/Dio client ke
/// endpoint backend:
/// - GET    /bookings/me
/// - PATCH  /bookings/:id/cancel
/// - POST   /tickets/scan
class TiketRemoteDataSourceImpl implements TiketRemoteDataSource {
  final List<TiketModel> _dummyBookings = [
    TiketModel(
      id: 'bk-001',
      kodeBooking: 'FGO-2026-001',
      qrToken: 'FUTSALGO|FGO-2026-001|bk-001',
      namaVenue: 'Arena Futsal Mandiri',
      namaLapangan: 'Lapangan A (Vinyl)',
      tanggalMain: DateTime.now().add(const Duration(days: 1)),
      jamMulai: '19:00',
      jamSelesai: '20:00',
      totalHarga: 120000,
      status: TiketStatus.aktif,
      namaPemesan: 'Adwa Mukilil',
    ),
    TiketModel(
      id: 'bk-002',
      kodeBooking: 'FGO-2026-002',
      qrToken: 'FUTSALGO|FGO-2026-002|bk-002',
      namaVenue: 'Sportiva Futsal Center',
      namaLapangan: 'Lapangan B (Sintetis)',
      tanggalMain: DateTime.now().add(const Duration(days: 3)),
      jamMulai: '20:00',
      jamSelesai: '21:00',
      totalHarga: 150000,
      status: TiketStatus.menungguPembayaran,
      namaPemesan: 'Adwa Mukilil',
    ),
    TiketModel(
      id: 'bk-003',
      kodeBooking: 'FGO-2026-003',
      qrToken: 'FUTSALGO|FGO-2026-003|bk-003',
      namaVenue: 'Arena Futsal Mandiri',
      namaLapangan: 'Lapangan C (Indoor)',
      tanggalMain: DateTime.now().subtract(const Duration(days: 2)),
      jamMulai: '18:00',
      jamSelesai: '19:00',
      totalHarga: 110000,
      status: TiketStatus.selesai,
      namaPemesan: 'Adwa Mukilil',
      waktuScan: DateTime.now().subtract(const Duration(days: 2)),
    ),
  ];

  @override
  Future<List<TiketModel>> getMyBookings() async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    return List<TiketModel>.from(_dummyBookings);
  }

  @override
  Future<TiketModel> cancelBooking({
    required String bookingId,
    String? alasan,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    final index = _dummyBookings.indexWhere((item) => item.id == bookingId);
    if (index == -1) {
      throw Exception('Booking tidak ditemukan.');
    }

    final current = _dummyBookings[index];
    if (!current.bisaBatal) {
      throw Exception('Booking dengan status ${current.status.label} tidak bisa dibatalkan.');
    }

    final updated = TiketModel.fromEntity(
      current.copyWith(
        status: TiketStatus.dibatalkan,
        alasanBatal: alasan?.trim().isEmpty ?? true ? 'Dibatalkan oleh member' : alasan!.trim(),
      ),
    );
    _dummyBookings[index] = updated;
    return updated;
  }

  @override
  Future<ScanResultModel> scanTiketQr({required String qrToken}) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    final index = _dummyBookings.indexWhere(
      (item) => item.qrToken == qrToken || item.kodeBooking == qrToken,
    );

    if (index == -1) {
      return ScanResultModel(
        valid: false,
        pesan: 'Tiket QR tidak terdaftar di sistem.',
        waktuVerifikasi: DateTime.now(),
      );
    }

    final current = _dummyBookings[index];
    if (current.status == TiketStatus.digunakan) {
      return ScanResultModel(
        valid: false,
        pesan: 'Tiket sudah pernah di-scan sebelumnya (anti scan ganda).',
        tiket: current,
        waktuVerifikasi: DateTime.now(),
      );
    }

    if (current.status != TiketStatus.aktif) {
      return ScanResultModel(
        valid: false,
        pesan: 'Tiket tidak aktif (status: ${current.status.label}).',
        tiket: current,
        waktuVerifikasi: DateTime.now(),
      );
    }

    final now = DateTime.now();
    final updated = TiketModel.fromEntity(
      current.copyWith(
        status: TiketStatus.digunakan,
        waktuScan: now,
      ),
    );
    _dummyBookings[index] = updated;

    return ScanResultModel(
      valid: true,
      pesan: 'Check-in berhasil! Selamat bermain.',
      tiket: updated,
      waktuVerifikasi: now,
    );
  }
}
