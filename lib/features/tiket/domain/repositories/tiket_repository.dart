import '../entities/scan_result_entity.dart';
import '../entities/tiket_entity.dart';

abstract class TiketRepository {
  Future<List<TiketEntity>> getMyBookings();

  Future<TiketEntity> cancelBooking({
    required String bookingId,
    String? alasan,
  });

  Future<ScanResultEntity> scanTiketQr({
    required String qrToken,
  });
}
